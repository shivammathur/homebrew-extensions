# typed: true
# frozen_string_literal: true

require File.expand_path("../Abstract/abstract-php-extension", __dir__)

# Class for Xdebug Extension
class XdebugAT74 < AbstractPhpExtension
  init
  desc "Xdebug PHP extension"
  homepage "https://github.com/xdebug/xdebug"
  url "https://github.com/xdebug/xdebug/archive/3.1.6.tar.gz"
  sha256 "217e05fbe43940fcbfe18e8f15e3e8ded7dd35926b0bee916782d0fffe8dcc53"
  revision 1
  head "https://github.com/xdebug/xdebug.git", branch: "master"
  license "PHP-3.0"

  bottle do
    root_url "https://ghcr.io/v2/shivammathur/extensions"
    manifest_sha256 "526b662e8eb3122f9967a26e18cf6a2fae2dabf3e779a24277281a559f7e99be"
    sha256 arm64_golden_gate: "a69523c53ab9d7f562fe5e2d2be84411ef723cd694d7b22698751ea06f77d6bd"
    sha256 arm64_tahoe:       "610bc310c19adfb572ef694305f987e80d23623ae9d97d7f88242c905417295b"
    sha256 arm64_sequoia:     "d152aa87ef04a4261d4db132be9f7bcc30e9996c12fbd3ad59c7980e450aee5d"
    sha256 arm64_linux:       "c4b0d6525dab9d0c592d2842a82f33f97e41a1e6cefe60e35bfa821d12f02be8"
    sha256 x86_64_linux:      "a11f2c626e4aa41fcbfe641340e900f50469dc7ff8c0bf9984d7ef98dcf6dfbf"
  end

  on_linux do
    depends_on "zlib-ng-compat"
  end

  def install
    inreplace "src/develop/develop.h", "xdebug_develop_minit()", "xdebug_develop_minit(INIT_FUNC_ARGS)"
    safe_phpize
    system "./configure", "--prefix=#{prefix}", phpconfig, "--enable-xdebug"
    system "make"
    prefix.install "modules/#{extension}.so"
    write_config_file
  end
end
