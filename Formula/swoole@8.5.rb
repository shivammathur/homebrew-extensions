# typed: true
# frozen_string_literal: true

require File.expand_path("../Abstract/abstract-php-extension", __dir__)

# Class for Swoole Extension
class SwooleAT85 < AbstractPhpExtension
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
    manifest_sha256 "1753e1d1097d3148192384159b0fd289f1952a7c8829bce1e75b43b549dc92ad"
    sha256 cellar: :any, arm64_golden_gate: "04e836df7ae9e4b159ea09eff29fd3666e557633b10406b14a1256e319b8744c"
    sha256 cellar: :any, arm64_tahoe:       "413e63e0d463072aaf8ca11eeeea64634e242a2503d494b9005a21bc59108aa3"
    sha256 cellar: :any, arm64_sequoia:     "2f6e870deb229cea0f84719025384b934179bc0221fd27c137b0fd979864f478"
    sha256 cellar: :any, arm64_linux:       "3696b48b86b12bd9f01f89ba0d880c4d9ff8aacf6480c74a7ca9a061142928d2"
    sha256 cellar: :any, x86_64_linux:      "b8eedf8741f07bc04d5017050fe512b0acc1da8123adf0c12fd983cf3e863526"
  end

  depends_on "brotli"
  depends_on "c-ares"
  depends_on "curl"
  depends_on "libpq"
  depends_on "sqlite"
  depends_on "openssl@4"
  depends_on "zstd"

  on_linux do
    depends_on "liburing"
    depends_on "zlib-ng-compat"
  end

  conflicts_with "swow@8.5", because: "both provide coroutine networking extensions"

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
    on_linux do
      args << "--enable-iouring"
      args << "--enable-uring-socket"
      args << "--with-liburing-dir=#{Utils::Path.formula_opt_prefix("liburing")}"
    end
    safe_phpize
    system "./configure", "--prefix=#{prefix}", phpconfig, *args
    system "make"
    prefix.install "modules/#{extension}.so"
    write_config_file
  end
end
