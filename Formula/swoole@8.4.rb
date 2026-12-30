# typed: true
# frozen_string_literal: true

require File.expand_path("../Abstract/abstract-php-extension", __dir__)

# Class for Swoole Extension
class SwooleAT84 < AbstractPhpExtension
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
    manifest_sha256 "10a0a14c5e970d3be5711fb8347d601f7cb801d156dd5ed50f59ee779aabf04f"
    sha256 cellar: :any, arm64_golden_gate: "69a0292b944fbf2b3f86dfe40c6856f556c2ecae122d939c05c30513e2ec4a20"
    sha256 cellar: :any, arm64_tahoe:       "d996a23cc41c109ac94df98bc59bb0c9adef2e54f812a3e7d7d1ff52be1ca57d"
    sha256 cellar: :any, arm64_sequoia:     "f24bd9e2ab7d5ab02a7b615b92507557fd193db2a239d0a54febfa821af18dc1"
    sha256 cellar: :any, arm64_linux:       "3bc474609cf2b50cb9e6668d42a11f3d6115d5101bc48ee5ad3b17ae41f193a6"
    sha256 cellar: :any, x86_64_linux:      "f43307094586b92b34802bec000f0cdaf42dbb881d979e1a0ba0f7f0b782ffb2"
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
