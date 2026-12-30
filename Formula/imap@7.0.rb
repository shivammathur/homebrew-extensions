# typed: true
# frozen_string_literal: true

require File.expand_path("../Abstract/abstract-php-extension", __dir__)

# Class for Imap Extension
class ImapAT70 < AbstractPhpExtension
  init
  desc "Imap PHP extension"
  homepage "https://github.com/php/php-src"
  url "https://github.com/shivammathur/php-src-backports/archive/a77ca9178c2ab613e3503ca9cf42327fa737b040.tar.gz"
  version "7.0.33"
  sha256 "a54d091ca0b5959b52ae330fc2a27e5563c772fe172ca4c582e572c67917b158"
  head "https://github.com/shivammathur/php-src-backports.git", branch: "PHP-7.0-security-backports"
  license "PHP-3.01"
  revision 3

  bottle do
    root_url "https://ghcr.io/v2/shivammathur/extensions"
    manifest_sha256 "5990c0c0d02402985a7a58d16e34fcadb8468f686aa85c169ffecceed66359d2"
    sha256 cellar: :any, arm64_golden_gate: "1efab1afd0d709dd82d0ba3b1f962751e7f74d98286cba85c717583474491fd7"
    sha256 cellar: :any, arm64_tahoe:       "9afe593de76da87d089bfbb926b395de160c5f1469ed2e887cfafbf98395c5a4"
    sha256 cellar: :any, arm64_sequoia:     "e610653906870629fc24c02aaf6eda7f52fb0762ba84b5e7c7c6059fdeeee125"
    sha256 cellar: :any, arm64_linux:       "ca0d24de8af481d1e7b8f552ab1304c9c4231880c225e9dd7c02a63f1d04ba15"
    sha256 cellar: :any, x86_64_linux:      "852ef8f16528a8bd24e262efb41e02b97f3dceaf057fc946dc277096d053ebaa"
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
