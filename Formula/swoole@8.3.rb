# typed: true
# frozen_string_literal: true

require File.expand_path("../Abstract/abstract-php-extension", __dir__)

# Class for Swoole Extension
class SwooleAT83 < AbstractPhpExtension
  init
  desc "Swoole PHP extension"
  homepage "https://github.com/swoole/swoole-src"
  url "https://github.com/swoole/swoole-src/archive/v6.3.1.tar.gz"
  sha256 "2d510e728789fd98d55b38ee71506c9a58c0b17bd125854f04939d1275cfdf81"
  head "https://github.com/swoole/swoole-src.git", branch: "master"
  license "Apache-2.0"

  livecheck do
    url :stable
    strategy :github_latest
  end

  bottle do
    root_url "https://ghcr.io/v2/shivammathur/extensions"
    manifest_sha256 "1e251b4272a906cb8f48ab739273f83852d22701a38fb104a86447ac83705d4b"
    sha256 cellar: :any, arm64_golden_gate: "cbb366f70bd9836c6d98c944d3011d7bcfe391e166d39ceded55f5399bb006af"
    sha256 cellar: :any, arm64_tahoe:       "d7450f8a3570a628266654e742d0121750086df712924d43042e7bf86571dbe1"
    sha256 cellar: :any, arm64_sequoia:     "a1437f23117aa92f3d5bdd111225f9f98bb4d5367eded1a48da6e25abde511e7"
    sha256 cellar: :any, arm64_linux:       "5afc87ad1c65fd40156ae4b576087ba6e9951fd0017dfb0d275f6a73e61b2522"
    sha256 cellar: :any, x86_64_linux:      "2f421c3d2e348f51871adb2b2e669823881cefafb03da028f66abb64afd7adc8"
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

  conflicts_with "swow@8.3", because: "both provide coroutine networking extensions"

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
