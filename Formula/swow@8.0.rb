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
    manifest_sha256 "bb1938114d51e93f1caa4b354555d47393852310e5bd427697f71b149fe0c53d"
    sha256               arm64_golden_gate: "da379994495a1398f048ee3cd7bb805c9badec6ea71c0fbed562ab1663625564"
    sha256               arm64_tahoe:       "83366412aa04935d319037118369ce1adbafdd26047caaf1a4af5d4d7c864faa"
    sha256               arm64_sequoia:     "26de7b538a78d821381bb7014cd89164472e2f7992a3456d71eaa5364bebb5fd"
    sha256 cellar: :any, arm64_linux:       "4d297a5942594d1edbe469d4eaaa19af0955e9f35537a86f38f8b71bb5b6e03b"
    sha256 cellar: :any, x86_64_linux:      "a50f9bd7f1d2711ad5bdd3e74b6df0382f7be40f0f4e74836cf8b990df633c53"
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
