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
  revision 2
  head "https://github.com/shivammathur/php-src-backports.git", branch: "PHP-5.6-security-backports-openssl11"
  license "PHP-3.01"

  bottle do
    root_url "https://ghcr.io/v2/shivammathur/extensions"
    manifest_sha256 "95520718cb38c2ee38715137ecd98b88c6c2e0b09f8842324970855aac8c70a3"
    sha256 cellar: :any, arm64_golden_gate: "69df46249dbaf7d1a8082ba2f869da508583f2ed5d85b7d4dd79ffa2b7939cea"
    sha256 cellar: :any, arm64_tahoe:       "23292b14d367e15417e82ecabcc62ed8a8dc8b89916704f9a496eda28e2cd31a"
    sha256 cellar: :any, arm64_sequoia:     "54e998b93184c3c50ff1fa37f4f8643f10e78ce908aa5c1046dad236abbf0177"
    sha256 cellar: :any, arm64_linux:       "28570b9d49e03902dfec9e9d90123eb8663f6f9a4c16d6cc284c40f483b88363"
    sha256 cellar: :any, x86_64_linux:      "a412498b7a275b21be3a13261946433563d2356484dbcf9d24456a42462e45b1"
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
