# typed: true
# frozen_string_literal: true

require File.expand_path("../Abstract/abstract-php-extension", __dir__)

# Class for Swoole Extension
class SwooleAT82 < AbstractPhpExtension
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
    manifest_sha256 "2832f9e9c4defe1baf1ef4fe9c6d4995e4e781a1c13202ea73182d34041d89ce"
    sha256 cellar: :any, arm64_golden_gate: "362332beceb174eece935e22c968cb42edc1bc7fb62d25fd03ffa36a81f8e453"
    sha256 cellar: :any, arm64_tahoe:       "47357aa2e2b9142b0c49f72721baf1173ebfd99480cc106c5fd3a6db91a728b0"
    sha256 cellar: :any, arm64_sequoia:     "91ed5cb907a8697ff7997b931cdad87f051ee3dcce90426c356be4bb350c9378"
    sha256 cellar: :any, arm64_linux:       "b7eb1f365423c463a49b65b3035ae21cecb29b73a8c8849d36c15a09dcd4a7c2"
    sha256 cellar: :any, x86_64_linux:      "09f4a99f641f683f0a9acaec418704e5c43985440f9277b7a6d4fcb20191ed80"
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
