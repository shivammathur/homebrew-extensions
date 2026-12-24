# typed: true
# frozen_string_literal: true

require File.expand_path("../Abstract/abstract-php-extension", __dir__)

# Class for Mcrypt Extension
class McryptAT70 < AbstractPhpExtension
  init
  desc "Mcrypt PHP extension"
  homepage "https://github.com/php/php-src"
  url "https://github.com/shivammathur/php-src-backports/archive/a77ca9178c2ab613e3503ca9cf42327fa737b040.tar.gz"
  version "7.0.33"
  sha256 "a54d091ca0b5959b52ae330fc2a27e5563c772fe172ca4c582e572c67917b158"
  head "https://github.com/shivammathur/php-src-backports.git", branch: "PHP-7.0-security-backports"
  license "PHP-3.01"

  bottle do
    root_url "https://ghcr.io/v2/shivammathur/extensions"
    rebuild 28
    manifest_sha256 "000232e73de7b1b9ef5fe90122239f5e8c14d10ab2262b5e49f9e77e5898a84d"
    sha256 cellar: :any, arm64_golden_gate: "6034aa14db2719189f391bcb4d6be75ab1ccb73175591ef8f177a410afaf69ed"
    sha256 cellar: :any, arm64_tahoe:       "4d5a4f6dd9ecfa8ab184ac2e59115e7571d62ec865ed4f23ab167d3c4e666d61"
    sha256 cellar: :any, arm64_sequoia:     "3bc455768d85bd12eb71395094c2fbbd70c8420560b01eb900fc1a2c3096341e"
    sha256 cellar: :any, arm64_linux:       "d952fc5f77a195cc6308800ad149a7755d0bcae1215f0f49056d0dcc7a02167d"
    sha256 cellar: :any, x86_64_linux:      "ec33442ce28b44ced407a882bf811ed9390f1fffe15d0bc4e292d21ca6a2440a"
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
