# typed: true
# frozen_string_literal: true

require File.expand_path("../Abstract/abstract-php-extension", __dir__)

# Class for Swoole Extension
class SwooleAT72 < AbstractPhpExtension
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
    manifest_sha256 "213599f3d1b35d424f3e56462a577e7d1954c37d79b86e0ce51133f878eac83a"
    sha256 cellar: :any, arm64_golden_gate: "61497efe898b010db7a917a92c0ac8edbb0b538f2569e197476a098bf92b8d7e"
    sha256 cellar: :any, arm64_tahoe:       "2537884ec29e2a5abb9f112726fc21a3e81376a08add5a58d8a2c5fbf0c1c2ae"
    sha256 cellar: :any, arm64_sequoia:     "495c1c1b9d2cf00712eed961e5eed11948d9bc28327f79dca05874c778fcd916"
    sha256 cellar: :any, arm64_linux:       "41511f4965aa15322bdc650404ce10d62b8aa2c04d1d45168ed3c766de44d227"
    sha256 cellar: :any, x86_64_linux:      "8031524655ead46e9b503ecb63293a71e11d3628ad34f5c4c793e371921100fe"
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
    inreplace "config.m4", "PHP_ADD_LIBRARY(atomic", ": #"
    inreplace "include/swoole_proxy.h", "#include <string>", "#include <string>\n#include <cstdint>"
    safe_phpize
    system "./configure", "--prefix=#{prefix}", phpconfig, *args
    system "make"
    prefix.install "modules/#{extension}.so"
    write_config_file
  end
end
