# typed: true
# frozen_string_literal: true

require File.expand_path("../Abstract/abstract-php-extension", __dir__)

# Class for Swoole Extension
class SwooleAT85 < AbstractPhpExtension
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
    manifest_sha256 "57032fc6d73a6233b1e41528458a8ba3dd1d7fb88d8dc73c6285380df093141b"
    sha256 cellar: :any, arm64_golden_gate: "97f750e01ef9bb9a20fd9af98b058d78454107487302d53a0849b97455ff5136"
    sha256 cellar: :any, arm64_tahoe:       "ef9d817b5d4e7d372b0eca54392062502fdd6d0222d16239946a54688d668a5f"
    sha256 cellar: :any, arm64_sequoia:     "9d3f6de460c0942656b23818414c1443a78495b22e5d3d855059b07e579281a1"
    sha256 cellar: :any, arm64_linux:       "4d60ae34956f240680a5f863873ca9d3bf72541e245c3bb645a5457f52173181"
    sha256 cellar: :any, x86_64_linux:      "1d803d9551b5bfd7cf47ac1d657d242ec27644e4e68035a8ee925dcba538b060"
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
