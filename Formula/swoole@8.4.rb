# typed: true
# frozen_string_literal: true

require File.expand_path("../Abstract/abstract-php-extension", __dir__)

# Class for Swoole Extension
class SwooleAT84 < AbstractPhpExtension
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
    manifest_sha256 "f483908108a8f0f6409d0bcf17011bfd8b54d7cc54846e124b710c3b73e5c579"
    sha256 cellar: :any, arm64_golden_gate: "b39b259dcc059afb79bfb7fba70d3a9938c146af6082374c93e5d91ff802524a"
    sha256 cellar: :any, arm64_tahoe:       "9c6a2561e1ff981f875eebb319b6d665639ad3082526313b35110a9d72f70674"
    sha256 cellar: :any, arm64_sequoia:     "a459931b2b00a34000f907e0dfddb07853f96f980f55bf28e1c7c41e4f9f0730"
    sha256 cellar: :any, arm64_linux:       "110dcb24931312b0ed5c965781d2ac95cd955ac385236e149d1b36a580f76a1d"
    sha256 cellar: :any, x86_64_linux:      "1d5fb8a0d69fdbac23a3125675743df186579ed9f7e5a5bfc9f7244eb84aca0d"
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

  conflicts_with "swow@8.4", because: "both provide coroutine networking extensions"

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
