# typed: true
# frozen_string_literal: true

require File.expand_path("../Abstract/abstract-php-extension", __dir__)

# Class for Swow Extension
class SwowAT80 < AbstractPhpExtension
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
    manifest_sha256 "fc8946e985275cb43ce966fc55ccd43edf584875672f6df5ac3d8ca7a57f30a9"
    sha256               arm64_golden_gate: "52f612918c6c940874f660b7d4896d6d507f365b313375177eccae5b03c7aec7"
    sha256               arm64_tahoe:       "2f5412daf060ff718c87cf8cdd1047c59e846414eb404f56a0bbd748154f13d7"
    sha256               arm64_sequoia:     "8ab2583d902e4725cf39bd13a7528a310db8870acb4cb0cd4820c8fe1c86f10b"
    sha256 cellar: :any, arm64_linux:       "3c51860ba3f607cf2d8ca3f516242f7d718770871945b29f719defa0b1b1ff7e"
    sha256 cellar: :any, x86_64_linux:      "32748a67f2c023ce21895a7204316133a815ea92fd4c258c20f26f7b75e63a31"
  end

  depends_on "openssl@4"
  depends_on "libpq"

  uses_from_macos "curl"

  conflicts_with "swoole@8.0", because: "both provide swoole-like coroutine functionality"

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
    inreplace %w[src/swow_stream.c src/swow_ssl.c],
              /ZSTR_INIT_LITERAL\(("[^"]*"),/, 'zend_string_init(ZEND_STRL(\1),'
    inreplace "src/swow_closure.c", "ZEND_BIND_EXPLICIT | ", ""
    # Io\Poll and Time\Duration require PHP 8.1.
    inreplace "config.m4", /^ +swow_(?:iopoll|time_duration)\.c \\\n/, ""
    inreplace "src/swow_main.c" do |s|
      s.gsub!(/^ +swow_(?:iopoll|time_duration)_(?:module|runtime)_(?:init|shutdown),\n/, "")
      s.gsub!(/^STD_ZEND_INI_BOOLEAN\("swow\.async_iopoll".*\n/, "")
    end
    inreplace "src/swow_sockets.c", "PHP_IS_TRANSIENT_ERROR(errno)", "(errno == EAGAIN || errno == EWOULDBLOCK)"
    safe_phpize
    system "./configure", "--prefix=#{prefix}", phpconfig, *args
    system "make"
    prefix.install "modules/#{extension}.so"
    write_config_file
  end
end
