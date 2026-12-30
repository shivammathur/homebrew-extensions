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
  revision 3

  bottle do
    root_url "https://ghcr.io/v2/shivammathur/extensions"
    manifest_sha256 "6847b0f06c64c52b01c983a73bff50a9634f05430fa996d52e645de28d34fe76"
    sha256 cellar: :any, arm64_golden_gate: "00bdfe1f2791a95b301f000c49ae2f909881ee07e619b20bac1c849d6e3d664e"
    sha256 cellar: :any, arm64_tahoe:       "1401a33d237b0a4a5b659778e95c188db4ee01929e1d99196b3e620461f122e2"
    sha256 cellar: :any, arm64_sequoia:     "055329a23bf4ba6a1a206fc847bc9b85cebeec7732873f5b3c2129d9e32b4904"
    sha256 cellar: :any, arm64_linux:       "7e9d44cfbf2849304ca109f0e1098936407235e0695c593c41b7a9cdc2332a61"
    sha256 cellar: :any, x86_64_linux:      "838c58fb93ac0ef947f93ce833904212ff02a0bc4137fb19ac120d1325fb9577"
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
