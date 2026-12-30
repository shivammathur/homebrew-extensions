# typed: true
# frozen_string_literal: true

require File.expand_path("../Abstract/abstract-php-extension", __dir__)

# Class for Swoole Extension
class SwooleAT81 < AbstractPhpExtension
  init
  desc "Swoole PHP extension"
  homepage "https://github.com/swoole/swoole-src"
  url "https://github.com/swoole/swoole-src/archive/v6.1.7.tar.gz"
  sha256 "46c8d9bcd1c972fe71a7aead3e43e1bcecde2d8390b393413d139f0a7486b8e9"
  revision 3
  head "https://github.com/swoole/swoole-src.git", branch: "master"
  license "Apache-2.0"

  bottle do
    root_url "https://ghcr.io/v2/shivammathur/extensions"
    manifest_sha256 "8039cb9355baefc537f753417a18d787cd099fae13c4b448c6f6edb0d468e913"
    sha256 cellar: :any, arm64_golden_gate: "6a3ceecd435017bff39bb468dcef614f8b9cf0b06c917542b60b10938e439355"
    sha256 cellar: :any, arm64_tahoe:       "6c495ed791d6293874c05a7f430d48734593d503a3d003df1d4a3db0f17534b4"
    sha256 cellar: :any, arm64_sequoia:     "0a48ceaedae6676a78ceab431beee2fe732b69ac50868e19dad2f30e424698fd"
    sha256 cellar: :any, arm64_linux:       "153dd51c0e92ccc38f19845db8b933cbb0b00f98d99f8f1bdfa99ba6f1b8c2d1"
    sha256 cellar: :any, x86_64_linux:      "1b16d81bd474aa96ec245ccdd160ecd527f84cfda154097ec6df06b346143164"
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

  conflicts_with "swow@8.1", because: "both provide coroutine networking extensions"

  def install
    args = %W[
      --enable-brotli
      --enable-cares
      --enable-http2
      --enable-mysqlnd
      --enable-openssl
      --with-openssl-dir=#{Utils::Path.formula_opt_prefix("openssl@4")}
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
