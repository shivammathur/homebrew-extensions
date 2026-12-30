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
    manifest_sha256 "783fed104fb80f5cc03e51063690e6ea02433c723e4d25687b06f08a55d63bb0"
    sha256 cellar: :any, arm64_golden_gate: "8c73fa1a255d23d7b3be2c4595d9d2e9107217f62c60782fb0248b67b4a58922"
    sha256 cellar: :any, arm64_tahoe:       "17746cde949df8c14e6d44044f2270f72556baff26472f2c0f4594d1e8afe495"
    sha256 cellar: :any, arm64_sequoia:     "6c822d0d80d3c4b6dcaaf0801236d9a6a2240929030e721472e6ae02e678b1f5"
    sha256 cellar: :any, arm64_linux:       "3c38e996ab94fc943fd628e5aca6f029ed63100c78bb7d2b475d639f2f45e3e3"
    sha256 cellar: :any, x86_64_linux:      "9c83ac1a1a458b9abb118e6ab15498e8f6ab59c4c68c4a3a32bc7a5939f15f46"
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
