# typed: true
# frozen_string_literal: true

require File.expand_path("../Abstract/abstract-php-extension", __dir__)

# Class for Imap Extension
class ImapAT87 < AbstractPhpExtension
  init
  desc "Imap PHP extension"
  homepage "https://github.com/php/pecl-mail-imap"
  url "https://pecl.php.net/get/imap-1.0.3.tgz"
  sha256 "0c2c0b1f94f299004be996b85a424e3d11ff65ac0a3c980db3213289a4a3faaf"
  revision 4
  head "https://github.com/php/pecl-mail-imap.git", branch: "main"
  license "PHP-3.01"

  livecheck do
    url "https://pecl.php.net/rest/r/imap/allreleases.xml"
    regex(/<v>(\d+\.\d+\.\d+(?:\.\d+)?)(?=<)/i)
  end

  bottle do
    root_url "https://ghcr.io/v2/shivammathur/extensions"
    manifest_sha256 "dbcf0f45bb8442539679cdd5ec40bf2d16da90024d77d4dd7ab1e643e401bad1"
    sha256 cellar: :any, arm64_golden_gate: "8fbd37507c93e501dd9c0cdfe448725c2abaae056ab7e6bea7f892802373fc91"
    sha256 cellar: :any, arm64_tahoe:       "bf38756952e19e74662b9e2bacfd66e84e36c67dd76e4f4179267d038317647c"
    sha256 cellar: :any, arm64_sequoia:     "41f6cc4383f4ee7cf17dca3d5193e1abd336897e6143bf7a2c13957e408e650e"
    sha256 cellar: :any, arm64_linux:       "697291f8b7be177de9fe950bb39faac5f1d05f8d53872c0d3696c7710700d61e"
    sha256 cellar: :any, x86_64_linux:      "67bc42db1abcbbeea0a7a9a563f9b4cc6d216820d5d9170d7a027d40083274c8"
  end

  depends_on "krb5"
  depends_on "openssl@4"
  depends_on "shivammathur/extensions/imap-uw"

  def install
    Dir.chdir "imap-#{version}"
    inreplace "php_imap.c", "0, Z_L(0)", "Z_L(0)"
    inreplace "php_imap.c", "INI_STR(", "zend_ini_string_literal("
    inreplace "php_imap.c", "XtOffsetOf", "offsetof"
    inreplace "php_imap.c", "FG(default_socket_timeout)", "PG(default_socket_timeout)"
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
