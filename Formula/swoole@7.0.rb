# typed: true
# frozen_string_literal: true

require File.expand_path("../Abstract/abstract-php-extension", __dir__)

# Class for Swoole Extension
class SwooleAT70 < AbstractPhpExtension
  init
  desc "Swoole PHP extension"
  homepage "https://github.com/swoole/swoole-src"
  url "https://github.com/swoole/swoole-src/archive/v4.3.5.tar.gz"
  sha256 "fad1f7129e54ffae8fce34c75912953f3afdea40945e2b4bf925be163faf7cfc"
  revision 4
  head "https://github.com/swoole/swoole-src.git", branch: "master"
  license "Apache-2.0"

  bottle do
    root_url "https://ghcr.io/v2/shivammathur/extensions"
    manifest_sha256 "2cf7674382c026ffc27d9e4eb284d04a1dc7e9905872c0af676e397e25a4e37f"
    sha256 cellar: :any, arm64_golden_gate: "72fbfa742d62287bd6cad2e981d10eb2084dc49c9f6312e7e6c0a544cc2de95f"
    sha256 cellar: :any, arm64_tahoe:       "3958fe2e22a0068a787838cee2e102df7685066d75fe92dbf77079bd5e6a2fbc"
    sha256 cellar: :any, arm64_sequoia:     "72c1361f29555b93d83f2dc1f3bc755aec19541585f8b960f8a9033161b654ae"
    sha256 cellar: :any, arm64_linux:       "c5735b756f859774f0bb229d5b2c939c1fec4a8aacceedc844a4b592c3c7e640"
    sha256 cellar: :any, x86_64_linux:      "caf05043a8a76fc7a47e06a9259da88e197b703f56aa71377e3040f2a1409a77"
  end

  depends_on "brotli"
  depends_on "libpq"
  depends_on "openssl@4"

  on_linux do
    depends_on "zlib-ng-compat"
  end

  def install
    args = %W[
      --enable-http2
      --enable-mysqlnd
      --enable-openssl
      --with-libpq-dir==#{Utils::Path.formula_opt_prefix("libpq")}
      --with-openssl-dir=#{Utils::Path.formula_opt_prefix("openssl@4")}
      --enable-sockets
      --enable-swoole
      --enable-swoole-json
    ]
    inreplace "config.m4", 'SW_CPU="arm"', 'SW_CPU="arm64"' if OS.mac? && Hardware::CPU.arm?
    inreplace "src/protocol/ssl.c", "#ifndef OPENSSL_NO_SSL3_METHOD",
              "#if !defined(OPENSSL_NO_SSL3_METHOD) && OPENSSL_VERSION_NUMBER < 0x40000000L"
    safe_phpize
    system "./configure", "--prefix=#{prefix}", phpconfig, *args
    system "make"
    prefix.install "modules/#{extension}.so"
    write_config_file
  end
end
