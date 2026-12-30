# typed: true
# frozen_string_literal: true

require File.expand_path("../Abstract/abstract-php-extension", __dir__)

# Class for Imap Extension
class ImapAT74 < AbstractPhpExtension
  init
  desc "Imap PHP extension"
  homepage "https://github.com/php/php-src"
  url "https://github.com/shivammathur/php-src-backports/archive/16c792ffdee6416b21b9ceea71feb3ea56867647.tar.gz"
  version "7.4.33"
  sha256 "54e333936c57504efa9ebd3eb68c6f6e7b2c45a75488368ceb771bdb6dcbdbd8"
  head "https://github.com/shivammathur/php-src-backports.git", branch: "PHP-7.4-security-backports"
  license "PHP-3.01"
  revision 3

  bottle do
    root_url "https://ghcr.io/v2/shivammathur/extensions"
    manifest_sha256 "7f392b944e18afa784b655902310273cf46f6692a6447a20b5c4cd9fc08a79ed"
    sha256 cellar: :any, arm64_golden_gate: "fda7ec0f77bbf0e7e8aec6d9a2f20de3fc4b1428c5edfd516c0a490fdb8f9f04"
    sha256 cellar: :any, arm64_tahoe:       "2a2a693f7cc68802f6ca251a2e1d309285542f340a09ea8e1292415cb8945506"
    sha256 cellar: :any, arm64_sequoia:     "d0d5e831f6ee28353b256da41b74f72e7f7650cf1d6827c5826f15ffc8691230"
    sha256 cellar: :any, arm64_linux:       "667ca328acf30c553d9c93f13503c594c2482ff0a872cfa8330062bf43520233"
    sha256 cellar: :any, x86_64_linux:      "47ad30f006b914e090f367cd99208a4ef3716bf15bc9accac72012cd85a37fc3"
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
