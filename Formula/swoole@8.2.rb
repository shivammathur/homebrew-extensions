# typed: true
# frozen_string_literal: true

require File.expand_path("../Abstract/abstract-php-extension", __dir__)

# Class for Swoole Extension
class SwooleAT82 < AbstractPhpExtension
  init
  desc "Swoole PHP extension"
  homepage "https://github.com/swoole/swoole-src"
  url "https://github.com/swoole/swoole-src/archive/v6.3.2.tar.gz"
  sha256 "ffd739e0e3caf564cdb28cccef9768581af507b72ccc18393e7abfed374aac9a"
  head "https://github.com/swoole/swoole-src.git", branch: "master"
  license "Apache-2.0"

  livecheck do
    url :stable
    strategy :github_latest
  end

  bottle do
    root_url "https://ghcr.io/v2/shivammathur/extensions"
    manifest_sha256 "cbdf8713463490364f28dc8d31c4bb0ebb29600fd591502b282b2681dc6b1968"
    sha256 cellar: :any, arm64_golden_gate: "ab470d1eba67c49c8ad37f39dcfc1e262fc625089e3c18dcbce26af67f24a8fe"
    sha256 cellar: :any, arm64_tahoe:       "6a031daa970a2100d1f1746e5ab03e9a7314ee46bfbf6983e799773f81b62de5"
    sha256 cellar: :any, arm64_sequoia:     "35b7e74c01692007b2decc38cad52f4c661b46da165835102763b39953d8e863"
    sha256 cellar: :any, arm64_linux:       "38d39b4e427384011145736c195e9e9bb34beccacfa94f925e95f9c24ce951d1"
    sha256 cellar: :any, x86_64_linux:      "614ae3651efee1ca1eae1069f0e606ab77e85a90a250e80ce7a8e795d5a2cf35"
  end

  depends_on "brotli"
  depends_on "c-ares"
  depends_on "curl"
  depends_on "libpq"
  depends_on "sqlite"
  depends_on "openssl@4"
  depends_on "zstd"

  on_linux do
    depends_on "zlib-ng-compat"
  end

  conflicts_with "swow@8.2", because: "both provide coroutine networking extensions"

  def install
    args = %w[
      --enable-brotli
      --enable-cares
      --enable-http2
      --enable-mysqlnd
      --enable-sockets
      --enable-swoole
      --enable-swoole-curl
      --enable-swoole-pgsql
      --enable-swoole-odbc=unixodbc
      --enable-swoole-sqlite
      --enable-zstd
    ]
    safe_phpize
    system "./configure", "--prefix=#{prefix}", phpconfig, *args
    system "make"
    prefix.install "modules/#{extension}.so"
    write_config_file
  end
end
