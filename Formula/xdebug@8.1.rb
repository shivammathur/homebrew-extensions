# typed: true
# frozen_string_literal: true

require File.expand_path("../Abstract/abstract-php-extension", __dir__)

# Class for Xdebug Extension
class XdebugAT81 < AbstractPhpExtension
  init
  desc "Xdebug PHP extension"
  homepage "https://github.com/xdebug/xdebug"
  url "https://github.com/xdebug/xdebug/archive/3.5.3.tar.gz"
  sha256 "954e56021668121ecc50b92d2ad1ce945f22ecf81ffc5bb5835219485b12ef5f"
  revision 1
  head "https://github.com/xdebug/xdebug.git", branch: "master"
  license "PHP-3.0"

  livecheck do
    url :stable
    regex(/^(\d+\.\d+\.\d+)$/)
    strategy :git
  end

  bottle do
    root_url "https://ghcr.io/v2/shivammathur/extensions"
    manifest_sha256 "b1b8b149329241bdbffe94b2b910ab0979da13ae1591cb4e1d7cc7edd4092c47"
    sha256 arm64_golden_gate: "4e2130e347d985b0c671749f8a111210d5a5c8624c5cc738fd1387087e323e71"
    sha256 arm64_tahoe:       "b6793f90da28dc3113b19b897deab2769f9fa22de0b903e564132f8e60980f64"
    sha256 arm64_sequoia:     "cc23035d6e1a0d1667601eada1a8fe8b6ca81b4109a9c90de4c70bae63cd23d2"
    sha256 arm64_linux:       "d8238551084a7eb5ed1da1bbde7605d7fc11ca58a4f37f65c20de93fb745e1c0"
    sha256 x86_64_linux:      "a9d54dd2e0f954fbf29e100667e1579a247d654ea9f864627017c532e552befb"
  end

  on_linux do
    depends_on "zlib-ng-compat"
  end

  def install
    patch_spl_symbols
    safe_phpize
    system "./configure", "--prefix=#{prefix}", phpconfig, "--enable-xdebug"
    system "make"
    prefix.install "modules/#{extension}.so"
    write_config_file
  end
end
