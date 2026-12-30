# typed: true
# frozen_string_literal: true

require File.expand_path("../Abstract/abstract-php-extension", __dir__)

# Class for Swoole Extension
class SwooleAT71 < AbstractPhpExtension
  init
  desc "Swoole PHP extension"
  homepage "https://github.com/swoole/swoole-src"
  url "https://github.com/swoole/swoole-src/archive/v4.5.10.tar.gz"
  sha256 "164d1a712a908e3186fe855afbfcbc9ff7bbb1e958552b6ad1cc36a32a72b3ab"
  revision 4
  head "https://github.com/swoole/swoole-src.git", branch: "master"
  license "Apache-2.0"

  bottle do
    root_url "https://ghcr.io/v2/shivammathur/extensions"
    manifest_sha256 "493208dab6017874979aa5d83f3ce0bb8fa57cb81b84105edc0567136f0583aa"
    sha256 cellar: :any, arm64_golden_gate: "037602ddaccbaf02e6b0e8554362a2ddbb30e50db5a223c78880160425a683f4"
    sha256 cellar: :any, arm64_tahoe:       "60345e266363c5206068dd26063da6d4cff07e1462515d3f6f6be1e5aa55d551"
    sha256 cellar: :any, arm64_sequoia:     "428847890d26af923fb076efaa45dada1678a76618f27cd0c309ce49d44f3acc"
    sha256 cellar: :any, arm64_linux:       "9114e5bc16835c76d2c8d09a2bae37c639974317e6ee8c352e29380e88e21b57"
    sha256 cellar: :any, x86_64_linux:      "e2721682ca372ef57ba8bf5b32e961fd5eff24d1d073269f41b6e476ccb71034"
  end

  depends_on "brotli"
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
      --enable-swoole-json
    ]
    inreplace "config.m4", 'SW_CPU="arm"', 'SW_CPU="arm64"' if OS.mac? && Hardware::CPU.arm?
    safe_phpize
    system "./configure", "--prefix=#{prefix}", phpconfig, *args
    system "make"
    prefix.install "modules/#{extension}.so"
    write_config_file
  end
end
