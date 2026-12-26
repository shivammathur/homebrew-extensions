# typed: true
# frozen_string_literal: true

# Class for Firebird Client
class FirebirdClient < Formula
  env :std if OS.linux?
  desc "Client libraries and headers for Firebird database"
  homepage "https://firebirdsql.org"
  url "https://github.com/FirebirdSQL/firebird/archive/refs/tags/v5.0.5.tar.gz"
  sha256 "8f8f7b57237d99fe9fdc40a7c52d9d11d0cb97b08c0b85186e395782f909c92e"
  # License references:
  # 1. https://firebirdsql.org/en/interbase-public-license
  # 2. https://www.firebirdsql.org/en/initial-developer-s-public-license-version-1-0/
  license "Interbase-1.0"
  compatibility_version 1

  livecheck do
    url :stable
    strategy :github_latest
  end

  bottle do
    root_url "https://ghcr.io/v2/shivammathur/extensions"
    manifest_sha256 "2bcd3f73d7aad163f79a7d9fd71b699283e6c6bb2b89e6733973351a4bb6ee0d"
    sha256 cellar: :any, arm64_golden_gate: "b08f2c003563301f8ded99fc4a43292ebfb428f4ce10a6c452e0dcbe4670ecc7"
    sha256 cellar: :any, arm64_tahoe:       "bcafa1a59e2f73f525f55b0c3e774aad64c7fb8a63877c21fce8135e6633cf65"
    sha256 cellar: :any, arm64_sequoia:     "71edf3104a196ae25e8b52e7bcdb4db49963ad2a2db05fe011b8a086cbc2a9bb"
    sha256               arm64_linux:       "3ca6d42659ff9d57be85fb420746f43d59b373bae25ebb713bef2cedece440ea"
    sha256               x86_64_linux:      "ace0ed4e567869b6dda439e3c9a990cda8a495f3a0ddebc3684425088892d825"
  end
  depends_on "autoconf" => :build
  depends_on "automake" => :build
  depends_on "cmake" => :build
  depends_on "libtool" => :build
  depends_on "pkgconf" => :build
  depends_on "boost"
  depends_on "icu4c@79"
  depends_on "libedit"
  depends_on "libtomcrypt"
  depends_on "libtommath"

  def install
    icu_prefix = formula_opt_prefix("icu4c@79")
    tommath_prefix = formula_opt_prefix("libtommath")
    tomcrypt_prefix = formula_opt_prefix("libtomcrypt")
    fb_build_lib = buildpath/"gen/Release/firebird/lib"
    fb_build_lib.mkpath
    icu_glob = OS.mac? ? "libicu*.dylib" : "libicu*.so*"
    Dir["#{icu_prefix}/lib/#{icu_glob}"].each { |library| cp library, fb_build_lib }
    tommath_glob = OS.mac? ? "libtommath*.dylib*" : "libtommath.so*"
    Dir["#{tommath_prefix}/lib/#{tommath_glob}"].each { |library| cp library, fb_build_lib }
    tomcrypt_glob = OS.mac? ? "libtomcrypt*.dylib*" : "libtomcrypt.so*"
    Dir["#{tomcrypt_prefix}/lib/#{tomcrypt_glob}"].each { |library| cp library, fb_build_lib }

    inreplace "configure.ac", "VCPKG_TRIPLET=fb-arm64-osx", "VCPKG_TRIPLET="
    inreplace "configure.ac", "VCPKG_TRIPLET=fb-x64-osx", "VCPKG_TRIPLET="
    inreplace "autogen.sh", "LIBTOOLIZE=libtoolize", "LIBTOOLIZE=glibtoolize" if OS.mac?
    inreplace "src/common/classes/alloc.h",
              "using is_always_equal = typename Alloc::is_always_equal;",
              <<~EOS
                using is_always_equal = typename Alloc::is_always_equal;
                using propagate_on_container_copy_assignment = std::false_type;
                using propagate_on_container_move_assignment = std::false_type;
                using propagate_on_container_swap = std::false_type;
              EOS
    if OS.mac?
      icu_versions = Dir["#{icu_prefix}/lib/libicuuc*.dylib"].filter_map do |path|
        File.basename(path)[/^libicuuc\.(\d+)(?:\.\d+)?\.dylib$/, 1]
      end
      icu_major = icu_versions.max_by(&:to_i)
      odie "Unable to determine ICU major version from #{icu_prefix}/lib" if icu_major.nil?

      inreplace "configure.ac" do |s|
        s.gsub!(%r{@rpath/libicudata\.\d+\.dylib}, "@rpath/libicudata.#{icu_major}.dylib")
        s.gsub!(%r{@rpath/libicuuc\.\d+\.dylib}, "@rpath/libicuuc.#{icu_major}.dylib")
        s.gsub!(/libicuuc\.\d+\.dylib/, "libicuuc.#{icu_major}.dylib")
        s.gsub!(/libicui18n\.\d+\.dylib/, "libicui18n.#{icu_major}.dylib")
      end
    end

    args = [
      "--prefix=#{prefix}",
      "--disable-rpath",
      "--with-gpre-cobol",
      "--with-system-boost",
      "--with-system-editline",
      "CPPFLAGS=-I#{icu_prefix}/include -I#{tommath_prefix}/include -I#{tomcrypt_prefix}/include",
      "LDFLAGS=-L#{icu_prefix}/lib -L#{tommath_prefix}/lib -L#{tomcrypt_prefix}/lib",
    ]
    args.unshift("VCPKG_INSTALLED=#{MacOS.sdk_path}/usr") if OS.mac?
    system "./autogen.sh", *args
    system "make"

    fb_release = buildpath/"gen/Release/firebird"
    lib.mkpath
    include.mkpath

    cp_r "#{fb_release}/include/.", include if (fb_release/"include").directory?
    cp_r "#{buildpath}/src/include/firebird", include if (buildpath/"src/include/firebird").directory?

    %w[ibase.h iberror.h ib_util.h].each do |header|
      header_path = buildpath/"src/include"/header
      cp header_path, include if header_path.exist?
    end

    if OS.mac?
      unversioned = fb_release/"lib/libfbclient.dylib"
      if unversioned.exist?
        cp unversioned, lib/"libfbclient.dylib"
      else
        dylibs = Dir["#{fb_release}/lib/libfbclient.dylib*"]
        odie "libfbclient.dylib was not built" if dylibs.empty?
        cp dylibs.max, lib/"libfbclient.dylib"
      end
    else
      sofiles = Dir["#{fb_release}/lib/libfbclient.so*"]
      sofiles.each { |library| cp library, lib }
      unless (lib/"libfbclient.so").exist?
        versioned = Dir["#{lib}/libfbclient.so*"].reject { |path| path.end_with?("libfbclient.so") }
        ln_sf Pathname.new(versioned.max).basename, lib/"libfbclient.so" if versioned.any?
      end
    end
  end

  test do
    assert_path_exists lib/shared_library("libfbclient")
  end
end
