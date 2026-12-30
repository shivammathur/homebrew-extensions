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
    manifest_sha256 "3dfff4a6660500faf1338d1917382653938c3ef088b1017f1b41fef541e72d07"
    sha256 cellar: :any, arm64_golden_gate: "7ee838d06256732e409e79e894546139c44cdaaa885cf2de5d6b405fd77e5479"
    sha256 cellar: :any, arm64_tahoe:       "553cc6cab5c83fe60ee11e0150b17b875e7e393c238714d9cb9753b2cbc95b22"
    sha256 cellar: :any, arm64_sequoia:     "f14df0e64973c73680f2343913a2ae60c14f43eb69597303e569123802bc7e3d"
    sha256 cellar: :any, arm64_linux:       "4a7c3d389e0472595ca37abe95c872d8782e84321a8a53ed5a1b479f184f8e43"
    sha256 cellar: :any, x86_64_linux:      "af804df8fec9c80e41c8ef57bf24ad1a88222bc8d93f86a8d4ef3125839d95e5"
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
