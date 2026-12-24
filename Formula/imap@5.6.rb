# typed: true
# frozen_string_literal: true

require File.expand_path("../Abstract/abstract-php-extension", __dir__)

# Class for Imap Extension
class ImapAT56 < AbstractPhpExtension
  init
  desc "Imap PHP extension"
  homepage "https://github.com/php/php-src"
  url "https://github.com/shivammathur/php-src-backports/archive/04fbf9492ad4e7f443392f7a69622af95e3f1188.tar.gz"
  version "5.6.40"
  sha256 "35083c568742a97aaf77aeed8f7d1934ab79aa4d66f0c1ccaff0cccad3a47499"
  revision 1
  head "https://github.com/shivammathur/php-src-backports.git", branch: "PHP-5.6-security-backports-openssl11"
  license "PHP-3.01"

  bottle do
    root_url "https://ghcr.io/v2/shivammathur/extensions"
    rebuild 5
    manifest_sha256 "0043835888e4ea7e896e9b432291a23fe1a27bdb8676f3846bbea4874284a7d2"
    sha256 cellar: :any, arm64_golden_gate: "433c7ae09735be243e606e0817b02305fea833b0fc2069ba4d136f619412711d"
    sha256 cellar: :any, arm64_tahoe:       "675dbe4b8bfdd8206b3d558d0fb7fa5b03d545e3d26942f1efb5c6e1116c7936"
    sha256 cellar: :any, arm64_sequoia:     "875f45ec6595038d95d43f78f89e9fdf0823a07fcbde35b6e8388c506af32443"
    sha256 cellar: :any, arm64_linux:       "9c256ed72ea19755b409728e9c19188d1b419031a8485342cd513597637883c6"
    sha256 cellar: :any, x86_64_linux:      "685994c74f4027442a3d8042245c55a70e21c12c1b83e93a14a0654e8ee3f890"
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
