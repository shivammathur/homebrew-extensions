# typed: true
# frozen_string_literal: true

require File.expand_path("../Abstract/abstract-php-extension", __dir__)

# Class for Swow Extension
class SwowAT81 < AbstractPhpExtension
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
    manifest_sha256 "d28f95c4114e23be892b52a878bde4beddfdec429616ae7df95e80a4d95b5ba9"
    sha256               arm64_golden_gate: "79ce2badec0cba96f17a16952a9adb82e4f410409c103bf8938a2ccd4590d33c"
    sha256               arm64_tahoe:       "269314db14a604f696bd14a39512beac8d2330dfd625022e0a4d7e90005d5c79"
    sha256               arm64_sequoia:     "1e46c469cb8b86bb7d55bf75333bafe6bce5cdaf49a5326d6679a9305f4145da"
    sha256 cellar: :any, arm64_linux:       "6cc2d77e41bf348caecb408b18128ff96f4f87e26e6bc141cbf02df7711d8d74"
    sha256 cellar: :any, x86_64_linux:      "5e67105c1bf616a5ee332da86d6d5fef365b3644ab60a5fc1ba32fcb7d31e4ab"
  end

  depends_on "openssl@4"
  depends_on "libpq"

  uses_from_macos "curl"

  conflicts_with "swoole@8.1", because: "both provide swoole-like coroutine functionality"

  def install
    # PHP exposed the socket read modes in its installed headers starting with 8.2.
    ENV.append "CPPFLAGS", "-DPHP_NORMAL_READ=1 -DPHP_BINARY_READ=2"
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
