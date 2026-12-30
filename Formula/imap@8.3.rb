# typed: true
# frozen_string_literal: true

require File.expand_path("../Abstract/abstract-php-extension", __dir__)

# Class for Imap Extension
class ImapAT83 < AbstractPhpExtension
  init
  desc "Imap PHP extension"
  homepage "https://github.com/php/php-src"
  url "https://www.php.net/distributions/php-8.3.38.tar.xz"
  sha256 "c66ae4a604629c44af9a702a60961053cbc989c3b1796c5d8f525a5a8f0ea415"
  revision 1
  head "https://github.com/php/php-src.git", branch: "PHP-8.3"
  license "PHP-3.01"

  livecheck do
    url "https://www.php.net/downloads?source=Y"
    regex(/href=.*?php[._-]v?(8\.3(?:\.\d+)*)\.t/i)
  end

  bottle do
    root_url "https://ghcr.io/v2/shivammathur/extensions"
    manifest_sha256 "98d3c8a27fbfeab69e33ed2f0a4112f225bae813d48fc5cdffddc97dc3fd3080"
    sha256 cellar: :any, arm64_golden_gate: "a67609e9ce29e9f40a8fb1d7d386736e08709e9b98b57f5a52be75e6f08e6008"
    sha256 cellar: :any, arm64_tahoe:       "8be85cce929efddefd796520ccf6b39b04a749bebbdf49f8dcc29b0a14b6afde"
    sha256 cellar: :any, arm64_sequoia:     "630aa6a3064290f11d8d911b11dbc788ed69645fb216bafaaa55f4add63e70a1"
    sha256 cellar: :any, arm64_linux:       "c92f3c2c810b5bfc8f441f11a8f8550e09eb85a7ac9dc56c02350c8db0627b46"
    sha256 cellar: :any, x86_64_linux:      "2864c90bb28e9ee93b352019e37d58759fd74b0a25e5277ac5b8b1f74dcedfdc"
  end

  depends_on "krb5"
  depends_on "openssl@4"
  depends_on "shivammathur/extensions/imap-uw"

  def install
    Dir.chdir "ext/#{extension}"
    safe_phpize
    system "./configure",
           "--prefix=#{prefix}",
           phpconfig,
           "--with-imap=shared, #{Utils::Path.formula_opt_prefix("imap-uw")}",
           "--with-imap-ssl=#{Utils::Path.formula_opt_prefix("openssl@4")}",
           "--with-kerberos"
    system "make"
    prefix.install "modules/#{extension}.so"
    write_config_file
    add_include_files
  end
end
