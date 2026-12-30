# typed: true
# frozen_string_literal: true

require File.expand_path("../Abstract/abstract-php-extension", __dir__)

# Class for Swoole Extension
class SwooleAT73 < AbstractPhpExtension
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
    manifest_sha256 "c6a7904e3629e0b33d99340028ce01f176adc2d78c3ab8baf1c7e63f1fc192bc"
    sha256 cellar: :any, arm64_golden_gate: "e14024c732e69c869cc72abe220e6b2adbfce32f539316496e6205a75de8a8c5"
    sha256 cellar: :any, arm64_tahoe:       "471f3cb9e522a83590dac9113b63631aa4019ef355536796fb72829b1bd6b9da"
    sha256 cellar: :any, arm64_sequoia:     "c8c8d9986b82cc54acbb913c70b1159bcc92822b082dbfc4e57004c8e6b528d8"
    sha256 cellar: :any, arm64_linux:       "754599982eccb14b2c2774c30053569204f868bad5719d4d6dcb504bbdf7ebea"
    sha256 cellar: :any, x86_64_linux:      "fe33ab52484fca36c8cff297be3e25de2a06a608fd78e9050b2b635254827db3"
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
