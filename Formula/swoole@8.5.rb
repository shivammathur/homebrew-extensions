# typed: true
# frozen_string_literal: true

require File.expand_path("../Abstract/abstract-php-extension", __dir__)

# Class for Swoole Extension
class SwooleAT85 < AbstractPhpExtension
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
    manifest_sha256 "8418a37cd0b22f449af8b8e75c7bc5776614e67d01fc034ee4a44a4ec940c55a"
    sha256 cellar: :any, arm64_golden_gate: "fd144cada423af386c6360e46c65c2a7f8695afece4eed600c84af2057495c57"
    sha256 cellar: :any, arm64_tahoe:       "ecd5f04b7f970cdc0f3f8d549bf8e214fda3915c7624fca72687a79daff3666f"
    sha256 cellar: :any, arm64_sequoia:     "ee283b26e42165ca2548a20704e98d3d70701f2b981c69ca1fde40d4962382bc"
    sha256 cellar: :any, arm64_linux:       "29917e042a5f459963832c2ddb8b50e1e62c779a5ff260d480159dfefd48f6b8"
    sha256 cellar: :any, x86_64_linux:      "cdf25abb81fe3354adee4e04529642899464c2a10fa314815952283aa08e3bd1"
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
