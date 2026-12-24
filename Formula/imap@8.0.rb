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
  revision 1
  version "8.0.30"
  head "https://github.com/shivammathur/php-src-backports.git", branch: "PHP-8.0-security-backports"
  license "PHP-3.01"

  bottle do
    root_url "https://ghcr.io/v2/shivammathur/extensions"
    rebuild 5
    manifest_sha256 "b8a82a2317b1f7726157c2bfed1c7378e1f53165cfd1323934e108704749e13d"
    sha256 cellar: :any, arm64_golden_gate: "052fedb14ac08c0a743ab42a45868c97ca61adb291965b5d2b345731401cdf28"
    sha256 cellar: :any, arm64_tahoe:       "0a8bf8b56c042b49439587476b14578d5e1b96778db52c5b690a4f9bf618cd02"
    sha256 cellar: :any, arm64_sequoia:     "8f69fc4a7c43a02acf0e631da8cb7eca6b060c16709727857ce65673ce53eaec"
    sha256 cellar: :any, arm64_linux:       "ebb42d3e15c56e43f053251bcfff3c935ee3247f2084e3aa2e1eca13a7ede6d4"
    sha256 cellar: :any, x86_64_linux:      "b333d83334ea7f02a4557d856dde7c4ce01a65389dfc43007844263c9edffdf8"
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
