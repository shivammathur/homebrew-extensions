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
    manifest_sha256 "34afa82db4f159f50a5964259b98a17236950b2c7a96eb2967270a1b5256f2eb"
    sha256 cellar: :any, arm64_golden_gate: "00165404748ac431eb34a2f35f8f2214176d6ac9b83ea422759c6f9937483af6"
    sha256 cellar: :any, arm64_tahoe:       "35a4e312a5ffca555942be8fc8edc5a16dba22f03629d34469cab1cda82978e3"
    sha256 cellar: :any, arm64_sequoia:     "4481d498a25c3d743ac1fbece93e8069f090385993b754ffd65acf0ec6c0d5a1"
    sha256 cellar: :any, arm64_linux:       "7eab1ce25be1eb452487a82d4654ee9d3cf0e00f882f2c869f4d9ad3a5252e22"
    sha256 cellar: :any, x86_64_linux:      "10524091046020383d3894199261dc161b98e2e9ca0abd6863d6a26c31e2fd54"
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
