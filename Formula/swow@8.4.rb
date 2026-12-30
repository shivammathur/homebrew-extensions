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
    manifest_sha256 "c837c7087c702ec257f1a650b04ef387f027ed65419ae3689ce957975559089d"
    sha256               arm64_golden_gate: "654fdd8b40aebf8be4498fb34cb5f257bfaac3c7c2f8805384f41979d745cc59"
    sha256               arm64_tahoe:       "49c5b1b953410dbcb409df1e8445e3a54213e9a117c94538be3e767b7192f2aa"
    sha256               arm64_sequoia:     "e9da3cc5f192ecdca9fe43648230595340fe6c959f63bf72e4bfdad32a3a060c"
    sha256 cellar: :any, arm64_linux:       "7a28934cd1d28f13e960ed376102445f2f5965ae503a8d1e91d39604d98a7da6"
    sha256 cellar: :any, x86_64_linux:      "e29a97684f4730b83e7383ce7c9208872d1a297d825e340209aa7053bf962055"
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
