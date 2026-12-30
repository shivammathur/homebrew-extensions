# typed: true
# frozen_string_literal: true

require File.expand_path("../Abstract/abstract-php-extension", __dir__)

# Class for Imap Extension
class ImapAT71 < AbstractPhpExtension
  init
  desc "Imap PHP extension"
  homepage "https://github.com/php/php-src"
  url "https://github.com/shivammathur/php-src-backports/archive/751a652c6ab96a2a6df14c7061c1a9e4bead307a.tar.gz"
  version "7.1.33"
  sha256 "0962261b8492bd6fa184c666b576e15bafa755bd421778b58260c68959f89864"
  head "https://github.com/shivammathur/php-src-backports.git", branch: "PHP-7.1-security-backports"
  license "PHP-3.01"
  revision 3

  bottle do
    root_url "https://ghcr.io/v2/shivammathur/extensions"
    manifest_sha256 "7ba9737333a584d5470c320db5039805203f00d8ac03841102fc27d8ed570f56"
    sha256 cellar: :any, arm64_golden_gate: "89a2dd02c00d6660bbdc4ef61845a1c13213d57ee49de7150431c97d5b3c94ee"
    sha256 cellar: :any, arm64_tahoe:       "6f28deb248167cf8c44b867b42f0c2b1ab046a539be8d7d77fc0702f64c6922b"
    sha256 cellar: :any, arm64_sequoia:     "797dd6119ecf0f78305bae6044b07c2c3362bcb24ce7813e313d68640c5dbb04"
    sha256 cellar: :any, arm64_linux:       "75de630f5f949eb9f9e7905c082f528e1189c628ea6ce0ba94ef98a5fa64c602"
    sha256 cellar: :any, x86_64_linux:      "af47dbad1b25af315d26c3fc6ff23f266d61cc382a15b83ebb5413132bbf7318"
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
