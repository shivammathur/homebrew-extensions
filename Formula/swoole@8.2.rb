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
    manifest_sha256 "4518aef4ebdb99bb821253c1e555026099d61841d80fbd6c231673b63030a3dd"
    sha256 cellar: :any, arm64_golden_gate: "45d379c052233e2a6124ea2ef0752079f317df708e23b79b1f08f5a028094105"
    sha256 cellar: :any, arm64_tahoe:       "b89246ddb34a2cc801e6bc2361c993ca20e4251680dbb3c15b1ef3107a4804a6"
    sha256 cellar: :any, arm64_sequoia:     "ca12be557f100e746e68027c39dad3a1198e36ce4ade7e4aa8807dec1993f197"
    sha256 cellar: :any, arm64_linux:       "23ef9df5ccb3bbf883ddbfad0b589823d23190b89ebb015cd0ba37d7eb5cde92"
    sha256 cellar: :any, x86_64_linux:      "c24e0756f6801e60bccde93435bdd0ec121a51450d8a13c0acd8f765e2d6ed25"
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
