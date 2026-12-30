# typed: true
# frozen_string_literal: true

require File.expand_path("../Abstract/abstract-php-extension", __dir__)

# Class for Imap Extension
class ImapAT81 < AbstractPhpExtension
  init
  desc "Imap PHP extension"
  homepage "https://github.com/php/php-src"
  url "https://www.php.net/distributions/php-8.1.34.tar.xz"
  sha256 "ffa9e0982e82eeaea848f57687b425ed173aa278fe563001310ae2638db5c251"
  revision 2
  head "https://github.com/php/php-src.git", branch: "PHP-8.1"
  license "PHP-3.01"

  bottle do
    root_url "https://ghcr.io/v2/shivammathur/extensions"
    manifest_sha256 "69a13b2e716c90cba0a0a513e7fdbb82d672cca0cd0cbd13d7b215d16c469f21"
    sha256 cellar: :any, arm64_golden_gate: "4a521e2e56b76196b30742c7181abab9f8b866733785ecb13dc18c3dfd00bb97"
    sha256 cellar: :any, arm64_tahoe:       "5b5919ac559e7f11561081827a98ba79fdc75ff73e73ca1a99103d3f2e9a0c77"
    sha256 cellar: :any, arm64_sequoia:     "4a1287ef456d7f1dcb5bc3105867e86cba46fe121cf3caa13e8f66f89476c298"
    sha256 cellar: :any, arm64_linux:       "658bd7ffc046a433df6f66618808b78b98fb49fe2125a5bd146c4074d7e5c8fe"
    sha256 cellar: :any, x86_64_linux:      "85ecd603eb888799b9e0de37c4c7c393ab70362d972af024fb1c95d4b507868a"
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
