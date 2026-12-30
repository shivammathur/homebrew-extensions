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
    manifest_sha256 "d4949688827db5fd040f3b356bd6da50bf0959dc49d806dd17f218e53605feb9"
    sha256 cellar: :any, arm64_golden_gate: "a8148e7c6ee42dd98974c95be57899c890af467246a6d5b9d601cbc29bdde275"
    sha256 cellar: :any, arm64_tahoe:       "5c09012fd18fb0c3598a887ba718c8eae94e6b8d15afd7bdc7dba5b8d790f8f7"
    sha256 cellar: :any, arm64_sequoia:     "e2eafd1edf0de2f8c202213d0773968dd8553e2e0abd21394a2e9f19d5d46c83"
    sha256 cellar: :any, arm64_linux:       "8867224526847be383890476e87b6a9c4334a73e52b18b80ac47c8d9acf8bafd"
    sha256 cellar: :any, x86_64_linux:      "3f4e64f90f0c13be50e2c153e02656c65b27cc571b8296f5f096df6a9da0c1bc"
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
