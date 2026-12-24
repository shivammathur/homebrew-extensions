# typed: true
# frozen_string_literal: true

require File.expand_path("../Abstract/abstract-php-extension", __dir__)

# Class for Imap Extension
class ImapAT72 < AbstractPhpExtension
  init
  desc "Imap PHP extension"
  homepage "https://github.com/php/php-src"
  url "https://github.com/shivammathur/php-src-backports/archive/755b6d483efc536507f6b7feffaa9c1669782913.tar.gz"
  version "7.2.34"
  sha256 "bac41682100f5e6070fbf36321b6b1b6e96086ece0458844640f15d3617ed929"
  head "https://github.com/shivammathur/php-src-backports.git", branch: "PHP-7.2-Security-backports"
  license "PHP-3.01"
  revision 2

  bottle do
    root_url "https://ghcr.io/v2/shivammathur/extensions"
    rebuild 5
    manifest_sha256 "409b331a7d373bc00af4662e6f998bcd5e4e55708ab850b7dc6a99df4d0360aa"
    sha256 cellar: :any, arm64_golden_gate: "e322559e7399d9fed1dc35878f4c2a50ad66dec331bc911da78c51122daae341"
    sha256 cellar: :any, arm64_tahoe:       "ab788c9b29728cde1f8db167ea539a63072b486fa3ac3491f2c7c0f3bbcef684"
    sha256 cellar: :any, arm64_sequoia:     "7b8ffbb70f002e1c18f4277f1002ee6fd242dcc52cbefd5e37379c3f91d1250d"
    sha256 cellar: :any, arm64_linux:       "3e699abbe1c22f4e604bd5940027989988909c353bfa7631ad15a9e5f2e97b1f"
    sha256 cellar: :any, x86_64_linux:      "876c5412dc7cc970abe87439b4517b9af806f647d8b3baf6ca24c5584950b34b"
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
