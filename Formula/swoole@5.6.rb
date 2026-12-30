# typed: true
# frozen_string_literal: true

require File.expand_path("../Abstract/abstract-php-extension", __dir__)

# Class for Swoole Extension
class SwooleAT56 < AbstractPhpExtension
  init
  desc "Swoole PHP extension"
  homepage "https://github.com/swoole/swoole-src"
  url "https://github.com/swoole/swoole-src/archive/v2.0.10-stable.tar.gz"
  sha256 "ea1c8cfdef0e43f2b34460f88f4aaa5c1ca5408126008d332ae4316e1c9549ff"
  revision 4
  head "https://github.com/swoole/swoole-src.git", branch: "master"
  license "Apache-2.0"

  bottle do
    root_url "https://ghcr.io/v2/shivammathur/extensions"
    manifest_sha256 "67648b87fb34fb7efd92530367ac4276bde025da4a08f2c91db29b83827f797a"
    sha256 cellar: :any, arm64_golden_gate: "0b4561df7e6c8c73306c310f5be7103b6e7d6ba489a0d4b7151d1cbd63aa6d3c"
    sha256 cellar: :any, arm64_tahoe:       "7238554fd656973bfe2ac238748b4943bc30ab5951e617454cae97d52e5fc423"
    sha256 cellar: :any, arm64_sequoia:     "29bf01a3e0f5f3d663f011086a6f35927615c38ba3f1c27118535c841fab1354"
    sha256 cellar: :any, arm64_linux:       "3d9bfd3bd14e60a3c4729f709e8809167c3202d5a5024bb0069339d9a92bf953"
    sha256 cellar: :any, x86_64_linux:      "d43f651e9f8a06897a05273fac12cc1681b88664dad7319ecb81f1a9ac6a27a7"
  end

  depends_on "brotli"
  depends_on "libnghttp2"
  depends_on "openssl@4"

  on_linux do
    depends_on "zlib-ng-compat"
  end

  def install
    args = %W[
      --enable-http2
      --enable-mysqlnd
      --enable-openssl
      --with-openssl-dir=#{Utils::Path.formula_opt_prefix("openssl@4")}
      --enable-sockets
      --enable-swoole
    ]
    inreplace "src/protocol/SSL.c", "#ifndef OPENSSL_NO_SSL3_METHOD",
              "#if !defined(OPENSSL_NO_SSL3_METHOD) && OPENSSL_VERSION_NUMBER < 0x40000000L"
    safe_phpize
    system "./configure", "--prefix=#{prefix}", phpconfig, *args
    system "make"
    prefix.install "modules/#{extension}.so"
    write_config_file
  end
end
