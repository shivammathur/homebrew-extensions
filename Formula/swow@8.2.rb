# typed: true
# frozen_string_literal: true

require File.expand_path("../Abstract/abstract-php-extension", __dir__)

# Class for Swow Extension
class SwowAT82 < AbstractPhpExtension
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
    manifest_sha256 "d2499e35030b860894a874ff1f06009f1e909e7dbb1e425571a615d1768b9536"
    sha256               arm64_golden_gate: "c6ed1b25c5e15d99dc6f36f6249144ed2a42dd2fdafa3e15ec98d4cec2d4d5d0"
    sha256               arm64_tahoe:       "34261ef50c23e49950eefd0f9f00160d2eb8d1db0b19b662df24f9105fc0f91a"
    sha256               arm64_sequoia:     "69db0f99d6ed61e09a8e70c4a6b44e760814c8880d8e47d7bb023124a04405ab"
    sha256 cellar: :any, arm64_linux:       "0114b83cb671b10d039c07f5d821d6527b985798245a1896d1d93a89d825d6cb"
    sha256 cellar: :any, x86_64_linux:      "13599009f3428017a2df39216c66fcf8f5a7e06c75bbc32015517f71d973d1e2"
  end

  depends_on "openssl@4"
  depends_on "libpq"

  uses_from_macos "curl"

  conflicts_with "swoole@8.2", because: "both provide swoole-like coroutine functionality"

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
