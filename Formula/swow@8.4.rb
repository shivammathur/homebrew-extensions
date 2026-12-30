# typed: true
# frozen_string_literal: true

require File.expand_path("../Abstract/abstract-php-extension", __dir__)

# Class for Swow Extension
class SwowAT84 < AbstractPhpExtension
  init
  desc "Concurrent coroutine network communication engine"
  homepage "https://github.com/swow/swow"
  url "https://github.com/swow/swow/archive/refs/tags/v2.2.0.tar.gz"
  sha256 "c21deb88a9f6d9e75940dc9d853d5bd58c8c8d00d0f0f8e590f513755f8f9f02"
  revision 1
  head "https://github.com/swow/swow.git", branch: "develop"
  license "Apache-2.0"

  livecheck do
    url :stable
    strategy :github_latest
  end

  bottle do
    root_url "https://ghcr.io/v2/shivammathur/extensions"
    manifest_sha256 "9e917e42e9096edad172bbf74e27f211b1ba23162ef4c5773c3d6aa4771b598a"
    sha256               arm64_golden_gate: "de29b0b0946b00ac370156743390e2a32618b85b337632845b4da2ddb1b87611"
    sha256               arm64_tahoe:       "2cef6ec8b788b0bc796089c408f806eb38ef7ad956c795bbc98577d2af95f519"
    sha256               arm64_sequoia:     "0c4730f39c2bcf67d4e1845a430c3f4e775f43b1ece52de02e491dce040b3033"
    sha256 cellar: :any, arm64_linux:       "cda06df00908dbbb3566309d8116089afbe079a1cd21b030ae66588d2963e6f1"
    sha256 cellar: :any, x86_64_linux:      "89cb57ff8196e3ad1e516bb84bffc50696aaaa4c2d08689dea94d2cb1529df92"
  end

  depends_on "openssl@4"
  depends_on "libpq"

  uses_from_macos "curl"

  conflicts_with "swoole@8.4", because: "both provide swoole-like coroutine functionality"

  def install
    args = %w[
      --enable-swow
      --enable-swow-ssl
      --enable-swow-curl
      --enable-swow-pdo-pgsql
    ]
    Dir.chdir "ext"
    safe_phpize
    system "./configure", "--prefix=#{prefix}", phpconfig, *args
    system "make"
    prefix.install "modules/#{extension}.so"
    write_config_file
  end
end
