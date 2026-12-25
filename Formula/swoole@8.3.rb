# typed: true
# frozen_string_literal: true

require File.expand_path("../Abstract/abstract-php-extension", __dir__)

# Class for Swoole Extension
class SwooleAT83 < AbstractPhpExtension
  init
  desc "Swoole PHP extension"
  homepage "https://github.com/swoole/swoole-src"
  url "https://github.com/swoole/swoole-src/archive/v6.3.3.tar.gz"
  sha256 "c04c4f5685d7bbeb99408af43d0cb773243e8be1edfa681b3ef3176ee71a1308"
  head "https://github.com/swoole/swoole-src.git", branch: "master"
  license "Apache-2.0"

  livecheck do
    url :stable
    strategy :github_latest
  end

  bottle do
    root_url "https://ghcr.io/v2/shivammathur/extensions"
    manifest_sha256 "51150e23dd665ee594e2c4abaa21407c63aa4386777e268a5c7e9225920b4350"
    sha256 cellar: :any, arm64_golden_gate: "1f9522a3bfc7f6589f3a6493eeb66a3b65326b0f71583c54d48fa58e36b4ba4f"
    sha256 cellar: :any, arm64_tahoe:       "1bb2a02b6553c48f5e78cef00fe06bcc8813bd851615ac3a5aebda2ece01411e"
    sha256 cellar: :any, arm64_sequoia:     "5262ceba4f7f0e211017ffee4902b408ba822b5eb8ea36a93684118d97639aca"
    sha256 cellar: :any, arm64_linux:       "130c767004c1fd66f3485ba74c5c95aad040182c925b74dc5386ce4ea6cb1d17"
    sha256 cellar: :any, x86_64_linux:      "1e4e89bf12050b2821696bae249773c1b2f488946b960ba11f83078d4af1f659"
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
