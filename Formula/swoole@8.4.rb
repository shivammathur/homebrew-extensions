# typed: true
# frozen_string_literal: true

require File.expand_path("../Abstract/abstract-php-extension", __dir__)

# Class for Swoole Extension
class SwooleAT84 < AbstractPhpExtension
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
    manifest_sha256 "ab358ead25c504c07428868538bd61216f80b22bb95a7bcceacf9d8297fea973"
    sha256 cellar: :any, arm64_golden_gate: "887c7aefb5836b835c2dfd4107aadb5d655587da43cedff845ec484c9efbf5ab"
    sha256 cellar: :any, arm64_tahoe:       "fe77b5c0295691c814bc013cfd6d77c1fb7e9304b5ec7d29e3af8c157b20b295"
    sha256 cellar: :any, arm64_sequoia:     "944b258712fad96e075d68f153fbe90be0b3a61b6385d50433d6debfc8e96fb1"
    sha256 cellar: :any, arm64_linux:       "d090265ed8faa59cac2e846b2cc739b26a9493d4540202db868138e5e64d1a87"
    sha256 cellar: :any, x86_64_linux:      "98e03897aff7395a976fbbe179d4cf86b16659c7407dfa23a1344596e21bb518"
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
