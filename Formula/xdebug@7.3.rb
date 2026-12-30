# typed: true
# frozen_string_literal: true

require File.expand_path("../Abstract/abstract-php-extension", __dir__)

# Class for Xdebug Extension
class XdebugAT73 < AbstractPhpExtension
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
    manifest_sha256 "0d6187498bbe32ea40c6fa2d6cc81d2a8f0d26b5dbfa7ae05f90bf8dd2305c86"
    sha256 arm64_golden_gate: "175f0b0047b2229fa5c96e4633669d1ccd2e0e88663ad7b28cd36f4df34b3594"
    sha256 arm64_tahoe:       "b4b5aebc01fa9faf4edcdf838df7b9d5f856815bc79eeb0661f24713386eb731"
    sha256 arm64_sequoia:     "fb84244c7b4db521168bb5e18790fa02069d0db8a0580f13227ca70e052a8f38"
    sha256 arm64_linux:       "20c5bd35d8d5aac23b27241ee105a805d43d61de0147f20f895e46d99f080d83"
    sha256 x86_64_linux:      "543a8923806f41a935da7106ca1b20f9560e9f43932d6affad896ac60f982c4e"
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
