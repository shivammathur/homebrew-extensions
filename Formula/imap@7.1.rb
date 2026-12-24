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
  revision 2

  bottle do
    root_url "https://ghcr.io/v2/shivammathur/extensions"
    rebuild 5
    manifest_sha256 "54ac9dc7440671d3e5a5af0dbb297a8889d60b0014d8d5537ab5f9e1566314c9"
    sha256 cellar: :any, arm64_golden_gate: "2ffaf2a93ffbba897c6eecdb898560f1d80484e49c9452da1c9e4b2491dd490c"
    sha256 cellar: :any, arm64_tahoe:       "a6642593818eef0dedba4f8ba94ab84e716fd1c5f1e3e47494bf92ca580fa1c8"
    sha256 cellar: :any, arm64_sequoia:     "f27d56bfcb42bd9e7b1bd8cc59f52c7174c211fc04ea4d0f0004e839163fce4e"
    sha256 cellar: :any, arm64_linux:       "76810632aa49dd172cb0eea41a24c89b24094a83507493bebb1f785ed875ed62"
    sha256 cellar: :any, x86_64_linux:      "545e1312ffb2f1c0e1888cd8784a7d263c18e6cbf3da8ba466d8c33ab767b15b"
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
