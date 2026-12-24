# typed: true
# frozen_string_literal: true

require File.expand_path("../Abstract/abstract-php-extension", __dir__)

# Class for Mcrypt Extension
class McryptAT71 < AbstractPhpExtension
  init
  desc "Mcrypt PHP extension"
  homepage "https://github.com/php/php-src"
  url "https://github.com/shivammathur/php-src-backports/archive/751a652c6ab96a2a6df14c7061c1a9e4bead307a.tar.gz"
  version "7.1.33"
  sha256 "0962261b8492bd6fa184c666b576e15bafa755bd421778b58260c68959f89864"
  head "https://github.com/shivammathur/php-src-backports.git", branch: "PHP-7.1-security-backports"
  license "PHP-3.01"

  bottle do
    root_url "https://ghcr.io/v2/shivammathur/extensions"
    rebuild 29
    manifest_sha256 "746cb283ed242668959a8224c79123c4936bc9196d0be758623ec348f58b6fae"
    sha256 cellar: :any, arm64_golden_gate: "f81423780b23b4120ee337a8b9e97879269bfd71fef0d372a22bcea151f367d4"
    sha256 cellar: :any, arm64_tahoe:       "9758941b7c26d470589bbcd44b5b0450139164f08925eb25993b19adbacfc7b0"
    sha256 cellar: :any, arm64_sequoia:     "2765eb5597043c902862e99eb45580e06bbfc273d54fdf0979c2cf4b5f21097e"
    sha256 cellar: :any, arm64_linux:       "4ad279987ef6630de58ed49614bad3a60edd02c611e6097f37c118a861ee2842"
    sha256 cellar: :any, x86_64_linux:      "7d83c667d52e819f03626b3eaeb71e8282124fb0232d3578aa7db88ecb03ec92"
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
