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
    manifest_sha256 "1c226d3d8cbbbf28782ccd71589cff0d5de2d3fd60fa07ba4ca91a6b04142490"
    sha256               arm64_golden_gate: "d5ec7638ace56a69e7099b571744c739b20d8c88f5c50b964fc27434aa2ce615"
    sha256               arm64_tahoe:       "b1fce5f466dc69a8fc79f846fa5b9bf0ddde3cbcd660746abd0f7f020f139762"
    sha256               arm64_sequoia:     "21315935da5fe00fa064c4f3fa6759d3776c27a93bda70d9f507aefecb897a03"
    sha256 cellar: :any, arm64_linux:       "5e82063bbfde1b999472cf6a478e891da67c99c180de32730cf19267523eba22"
    sha256 cellar: :any, x86_64_linux:      "f0d55f397c16fd8f485b724ba35aa4c712cf2484057afce4797c8df26034b852"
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
