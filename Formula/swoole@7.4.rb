# typed: true
# frozen_string_literal: true

require File.expand_path("../Abstract/abstract-php-extension", __dir__)

# Class for Swoole Extension
class SwooleAT74 < AbstractPhpExtension
  init
  desc "Swoole PHP extension"
  homepage "https://github.com/swoole/swoole-src"
  url "https://github.com/swoole/swoole-src/archive/v4.8.11.tar.gz"
  sha256 "b81c682e4b865d6e3839b8b83640242f54127f669550111f5e99fae80ef1e142"
  revision 5
  head "https://github.com/swoole/swoole-src.git", branch: "master"
  license "Apache-2.0"

  bottle do
    root_url "https://ghcr.io/v2/shivammathur/extensions"
    manifest_sha256 "89f0009ffdd2fdbecae6babac43c2bad00eb88992c3f321716acb35009b84afc"
    sha256 cellar: :any, arm64_golden_gate: "1c81c23b7850e3f48f76d378163a0dea0a0e6858dc99871a3406494398cfea04"
    sha256 cellar: :any, arm64_tahoe:       "83a868a4849e109396856e2cacc33ac739be80202323f55fcd745492e7593a6e"
    sha256 cellar: :any, arm64_sequoia:     "82fee6bfb3d9f5042eb1832916018de96605813775dd7a1a568f01ad170f54e3"
    sha256 cellar: :any, arm64_linux:       "619c7b2f918270332e2629fda5ae86c1f2765e7f57f6df040900cb3d196debbc"
    sha256 cellar: :any, x86_64_linux:      "c2754b2dba3f7fdf145562fada0a714cb102bf44d00daee79360214941976457"
  end

  depends_on "brotli"
  depends_on "c-ares"
  depends_on "curl"
  depends_on "libpq"
  depends_on "openssl@4"

  on_linux do
    depends_on "zlib-ng-compat"
  end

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
    inreplace "include/swoole_proxy.h", "#include <string>", "#include <string>\n#include <cstdint>"
    safe_phpize
    system "./configure", "--prefix=#{prefix}", phpconfig, *args
    system "make"
    prefix.install "modules/#{extension}.so"
    write_config_file
  end
end
