# typed: true
# frozen_string_literal: true

require File.expand_path("../Abstract/abstract-php-extension", __dir__)

# Class for Swow Extension
class SwowAT85 < AbstractPhpExtension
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
    manifest_sha256 "0654560dea91bc42f5edad4de2da264f5b8f57956df89896528320fb1b61d604"
    sha256               arm64_golden_gate: "f311301e85cbe38b3c976376bff368f67c43fd2741f6c066fc350c1a6cf290bf"
    sha256               arm64_tahoe:       "7d3410c300ea26dcf84640f8d07fa39a4aa5beb897f0a3f4ca370bad79cfb9ea"
    sha256               arm64_sequoia:     "4f99a2f01f423fcfe19e02a858288828e515870aaea2de7ca540d2c91e13a278"
    sha256 cellar: :any, arm64_linux:       "dca29bd9158744c053d1cdf016d0897bd587c2176de602616ee22778f7268c88"
    sha256 cellar: :any, x86_64_linux:      "ae70fbb6746488ab20c43b6c7a1f983ed90c0fbf34b763033f11f4632c625913"
  end

  depends_on "openssl@4"
  depends_on "libpq"

  uses_from_macos "curl"

  conflicts_with "swoole@8.5", because: "both provide swoole-like coroutine functionality"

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
