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
    manifest_sha256 "8ba7c0c74bbe50b77e7773acbca33878c355bd4811b9b5ab80fffa91a4671de4"
    sha256               arm64_golden_gate: "6c263cb231d3a238b4d5ee55661bbff941754fa527c7f1f282fc81d2502948df"
    sha256               arm64_tahoe:       "4d992439c20e71649cba10f6a491e5b55d909d56071fb40796487a29dca3553a"
    sha256               arm64_sequoia:     "443b79f9c8e18300313f60e2bcd5850797f3c3ce41acaeaa475f4c45d3d9c09c"
    sha256 cellar: :any, arm64_linux:       "9eea4ccdfa4bdd8d768e4613f741a1ac775a0e21371f5f507b192bdef6557a4c"
    sha256 cellar: :any, x86_64_linux:      "89cd4dff06ab70e04d6a032a1cbc9cfe52157457e9eb6897f6d17b25132fad90"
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
