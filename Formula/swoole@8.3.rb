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
  revision 1
  head "https://github.com/swoole/swoole-src.git", branch: "master"
  license "Apache-2.0"

  livecheck do
    url :stable
    strategy :github_latest
  end

  bottle do
    root_url "https://ghcr.io/v2/shivammathur/extensions"
    manifest_sha256 "2a9bca9cc56a4590853a3d9de383a78f36d8e3dd16de7005b62258cf6e4710bb"
    sha256 cellar: :any, arm64_golden_gate: "915ae1143c6ee559c0aa7cb5613fd279e49fb1bd7b8c5ce8ac982efde5b88d88"
    sha256 cellar: :any, arm64_tahoe:       "37b190b81ebdd583062d0eb52a5bf45e711a82438b84ac8609b1180461d62e2f"
    sha256 cellar: :any, arm64_sequoia:     "34f3e9b769f5da977c23bf9e2c8c8ff6523bae449e37c2a0889e725fc517cdfd"
    sha256 cellar: :any, arm64_linux:       "74e630ffad36f9d135918015cf0118b28e30c150dc6891f4d709617e3f5ecb76"
    sha256 cellar: :any, x86_64_linux:      "6603e5a118f333fdd68adddb60f2eb4686fb6014792313b41630d1f9beda1d20"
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
