# typed: true
# frozen_string_literal: true

require File.expand_path("../Abstract/abstract-php-extension", __dir__)

# Class for Swoole Extension
class SwooleAT80 < AbstractPhpExtension
  init
  desc "Swoole PHP extension"
  homepage "https://github.com/swoole/swoole-src"
  url "https://github.com/swoole/swoole-src/archive/v5.1.6.tar.gz"
  sha256 "0df87a2257f800607d38b6c703789facae5e1d9a9e78cd4a52c3fdc9b6fb64eb"
  revision 5
  head "https://github.com/swoole/swoole-src.git", branch: "master"
  license "Apache-2.0"

  bottle do
    root_url "https://ghcr.io/v2/shivammathur/extensions"
    manifest_sha256 "89ceef1aa3cc0bd31fbbfb428d4166cd28113d74ac299b924c5b02eb5a2b06d4"
    sha256 cellar: :any, arm64_golden_gate: "f57211f2be77553e8c68e8bb51874561d67d84fed49540a8763c9fc579feef92"
    sha256 cellar: :any, arm64_tahoe:       "ce0d3a5b4e2a8c331ff7248c2dec4e0a000181298fa36cbeae7f909b3511ffff"
    sha256 cellar: :any, arm64_sequoia:     "b9ed87e33bf0bbfe84a2331b3ff128a5a8ca828c34214ce370afd776e9bf7614"
    sha256 cellar: :any, arm64_linux:       "2534dd0263b43def33aaf5d99dde0d4b3b5e2fa4f62e5fb28a57644160b60fe9"
    sha256 cellar: :any, x86_64_linux:      "9a2b93d51cfd20b50e90dd2d4eb3491fa499888b6c312f326a6d0a3014613777"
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

  conflicts_with "swow@8.0", because: "both provide coroutine networking extensions"

  def install
    args = %W[
      --enable-brotli
      --enable-cares
      --enable-http2
      --enable-mysqlnd
      --enable-openssl
      --with-openssl-dir=#{Utils::Path.formula_opt_prefix("openssl@4")}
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
