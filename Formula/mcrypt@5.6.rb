# typed: true
# frozen_string_literal: true

require File.expand_path("../Abstract/abstract-php-extension", __dir__)

# Class for Mcrypt Extension
class McryptAT56 < AbstractPhpExtension
  init
  desc "Mcrypt PHP extension"
  homepage "https://github.com/php/php-src"
  url "https://github.com/shivammathur/php-src-backports/archive/04fbf9492ad4e7f443392f7a69622af95e3f1188.tar.gz"
  version "5.6.40"
  sha256 "35083c568742a97aaf77aeed8f7d1934ab79aa4d66f0c1ccaff0cccad3a47499"
  head "https://github.com/shivammathur/php-src-backports.git", branch: "PHP-5.6-security-backports-openssl11"
  license "PHP-3.01"

  bottle do
    root_url "https://ghcr.io/v2/shivammathur/extensions"
    rebuild 26
    manifest_sha256 "3c5fbe5c3f2aad329ffd89aa0292bbe919272b41cc304b92d8a944f5fc671a8b"
    sha256 cellar: :any, arm64_golden_gate: "7875f41135b872205e2e9c4fa439d426264281fce12756eaf2e4312abaefcfbf"
    sha256 cellar: :any, arm64_tahoe:       "2957bf22fe9c3095dca079c2d408266961bc21cae30ff6b7dfc23d119141ac31"
    sha256 cellar: :any, arm64_sequoia:     "9db6c2decabe254078c5bc04e25674bc3fcfe93e4fccd6365b846765d290ae06"
    sha256 cellar: :any, arm64_linux:       "e423318742423c7444616cdd1597951b5f0e7f39f17090368aeafbbae68311ea"
    sha256 cellar: :any, x86_64_linux:      "a4f2233a182fe232d0eee232e14c89bc920315ab7a4fcbd4d43375ed1a5076b6"
  end

  depends_on "automake" => :build
  depends_on "libtool"

  resource "libmcrypt" do
    url "https://downloads.sourceforge.net/project/mcrypt/Libmcrypt/2.5.8/libmcrypt-2.5.8.tar.gz"
    sha256 "e4eb6c074bbab168ac47b947c195ff8cef9d51a211cdd18ca9c9ef34d27a373e"
  end

  def install
    # Work around configure issues with Xcode 12
    ENV.append "CFLAGS", "-Wno-implicit-function-declaration"
    ENV.append "CFLAGS", "-Wno-implicit-int"

    resource("libmcrypt").stage do
      # Workaround for ancient config files not recognising aarch64 macos.
      automake_version = Formula["automake"].version.major_minor
      %w[config.guess config.sub].each do |fn|
        cp "#{Utils::Path.formula_opt_prefix("automake")}/share/automake-#{automake_version}/#{fn}", fn
      end

      # Avoid flat_namespace usage on macOS
      inreplace "./configure", "${wl}-flat_namespace ${wl}-undefined ${wl}suppress", "" if OS.mac?

      system "./configure", "--prefix=#{prefix}",
                            "--mandir=#{man}"
      system "make", "install"
    end

    Dir.chdir "ext/#{extension}"
    safe_phpize
    system "./configure",
           "--prefix=#{prefix}",
           phpconfig,
           "--with-mcrypt=#{prefix}"
    system "make"
    prefix.install "modules/#{extension}.so"
    write_config_file
    add_include_files
  end
end
