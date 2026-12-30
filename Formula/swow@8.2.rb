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
    manifest_sha256 "de4868e6abcf47bbe3e758a1fa1f19e760a3455e8fa0e59359c7f3ed115d3185"
    sha256               arm64_golden_gate: "24ae36f36a80ea5ee55e85468ec34c080799226634169537a4fdd7627e762c3e"
    sha256               arm64_tahoe:       "ae5b00c8a9b730deb45e18a5f944993f3393a457601dcfd88421114e0693fc6d"
    sha256               arm64_sequoia:     "9972a5b72e62892b5acc3e635dfb5c1be6738b74063dcc3cd00099f1f5aaac26"
    sha256 cellar: :any, arm64_linux:       "200a3a4b3e1e1a09e40df7adc9b5b45afcc757e39b775038fcd699fab7728275"
    sha256 cellar: :any, x86_64_linux:      "3b8563906e2f671bdb301c30ccdb1164c9436b4fe65d7026ca7ba3a1660148e0"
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
