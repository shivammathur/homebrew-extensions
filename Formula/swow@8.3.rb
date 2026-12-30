# typed: true
# frozen_string_literal: true

require File.expand_path("../Abstract/abstract-php-extension", __dir__)

# Class for Swow Extension
class SwowAT83 < AbstractPhpExtension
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
    manifest_sha256 "badec2694282a055442daf72cc126646c1c854784cf326f2681874840dd4ebec"
    sha256               arm64_golden_gate: "9f5b18ab8102b8dc8059e5f15e56b035fc65e401c75fdca343bec5325c112677"
    sha256               arm64_tahoe:       "d74358929cf4038dcb20205b07a9f5d48ea95d88d222ca09040ff507baa59f43"
    sha256               arm64_sequoia:     "3c92d9476639594ff4db89a5cfb29ff272fee21b903394fc9628857823faee5d"
    sha256 cellar: :any, arm64_linux:       "b5616625baa836371fc5a64aab05ab9545510806b71555b2a63af12e01676f5c"
    sha256 cellar: :any, x86_64_linux:      "3f91a765fa319fd14992c19c33507234fdf1dd4ee67bed61d49593dcb4f8f8f5"
  end

  depends_on "openssl@4"
  depends_on "libpq"

  uses_from_macos "curl"

  conflicts_with "swoole@8.3", because: "both provide swoole-like coroutine functionality"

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
