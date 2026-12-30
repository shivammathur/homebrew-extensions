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
    manifest_sha256 "ae4d04489156ce035c430c8290b6c25365bdeced038fc4e548d927e876eaf159"
    sha256               arm64_golden_gate: "d5dc72a8b35d1cd7f71c8b4c72174ab835f09b6f224c171710f7cee6ef904c3f"
    sha256               arm64_tahoe:       "fe4820f1c67fe28e3e68ecd69108ba0dd4ae59f05fbfebfdfe44f8b540749e2e"
    sha256               arm64_sequoia:     "8b273e5e2164b7b4985d6a8960bfb6b6f3b2c414af7ce4842404c9d6263af85c"
    sha256 cellar: :any, arm64_linux:       "4d12e27a190d10601fd70a9b2b2741ab7fdd8a35229f1e78114982a30e704914"
    sha256 cellar: :any, x86_64_linux:      "1e826e62723d8d60bf256608bf4899b393b7e0754f64418feb743f4bb3ab636d"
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
