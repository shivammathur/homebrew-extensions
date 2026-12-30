# typed: true
# frozen_string_literal: true

require File.expand_path("../Abstract/abstract-php-extension", __dir__)

# Class for Swoole Extension
class SwooleAT82 < AbstractPhpExtension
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
    manifest_sha256 "24d74ef269043ecd5c66f53ace6d43fcce52957de967efebefabbd44d892a73c"
    sha256 cellar: :any, arm64_golden_gate: "832b56661cf51ea4e3532b9c932747a01efff8bbf1bcd244b405130c562d3263"
    sha256 cellar: :any, arm64_tahoe:       "cc55cd47c0309c67b63bb9a1107b7e5ce7444dce4a746e6179caf70c94b90631"
    sha256 cellar: :any, arm64_sequoia:     "61b809dd0f1a229e9eacccde533c99b9bef136e697e1307f93849854a9801059"
    sha256 cellar: :any, arm64_linux:       "ebc0c761125cea7bf2f1dabef8e7d3ceaa245d000f9e97813f47a0d43a573903"
    sha256 cellar: :any, x86_64_linux:      "a37e62bc487f84918428ffd2ea0763d82919ac846dec91499490e988f600a39d"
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
