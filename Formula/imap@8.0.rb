# typed: true
# frozen_string_literal: true

require File.expand_path("../Abstract/abstract-php-extension", __dir__)

# Class for Imap Extension
class ImapAT80 < AbstractPhpExtension
  init
  desc "Imap PHP extension"
  homepage "https://github.com/php/php-src"
  url "https://github.com/shivammathur/php-src-backports/archive/27964b7474b63884b8c73239feefb6076919c9b8.tar.gz"
  sha256 "4a0ab4cd5c71d8717f929781cb96903ded9999ec9d7d719d3dcfd3b70602a2ab"
  revision 2
  version "8.0.30"
  head "https://github.com/shivammathur/php-src-backports.git", branch: "PHP-8.0-security-backports"
  license "PHP-3.01"

  bottle do
    root_url "https://ghcr.io/v2/shivammathur/extensions"
    manifest_sha256 "6be1ee9589cd0bed28f66a33955911bb1b630c9b4ac25bb0ed269989e46152c3"
    sha256 cellar: :any, arm64_golden_gate: "0d29e55ecc49a0d55267a32528047bc203ffadfa1ad7b655694f2cafa334c86b"
    sha256 cellar: :any, arm64_tahoe:       "1dba8e743726d7631073d8a6461d15b2dc629f8834a29c87e9fe4be0989d8adb"
    sha256 cellar: :any, arm64_sequoia:     "c9e6c2493924b96924492dc14b7ad9d6d5c299957946ce024306fdc5d1d13fe3"
    sha256 cellar: :any, arm64_linux:       "b01825f15d7f34adf43ce39909c6db1c9bb41272f266fe3cb41c8278bc8065aa"
    sha256 cellar: :any, x86_64_linux:      "4c31fb83bd7a1157099dfcb121900b7b47fb7cdd67d7e9d19c683ca18b46bafb"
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
