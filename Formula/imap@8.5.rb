# typed: true
# frozen_string_literal: true

require File.expand_path("../Abstract/abstract-php-extension", __dir__)

# Class for Imap Extension
class ImapAT85 < AbstractPhpExtension
  init
  desc "Imap PHP extension"
  homepage "https://github.com/php/pecl-mail-imap"
  url "https://pecl.php.net/get/imap-1.0.3.tgz"
  sha256 "0c2c0b1f94f299004be996b85a424e3d11ff65ac0a3c980db3213289a4a3faaf"
  head "https://github.com/php/pecl-mail-imap.git", branch: "main"
  license "PHP-3.01"
  revision 3

  livecheck do
    url "https://pecl.php.net/rest/r/imap/allreleases.xml"
    regex(/<v>(\d+\.\d+\.\d+(?:\.\d+)?)(?=<)/i)
  end

  bottle do
    root_url "https://ghcr.io/v2/shivammathur/extensions"
    manifest_sha256 "b202440014d0836930b72468765920350ee74eeb01d13fd6641fb0895b06da65"
    sha256 cellar: :any, arm64_golden_gate: "fa6c05d0fa99490436e7f6a8226b917a5edec62dcdca66dafa7a9f505b43edcc"
    sha256 cellar: :any, arm64_tahoe:       "7cc04a78c0d16f98f7e15f09647019c197aacf0e40c545b9ec4ea2aa41cde074"
    sha256 cellar: :any, arm64_sequoia:     "4c9ddbc84bcec092470bbfec5ac0df5588484bf16a20c3c52918f0651d6be332"
    sha256 cellar: :any, arm64_linux:       "8560de1fbd983a5d5f3f634ee5903586ebeaacf52cad1deeaff682eefd6b5e4b"
    sha256 cellar: :any, x86_64_linux:      "ffe4d8e00b6ef01aed6c5bbb1483971bfbf72e2f3a724c7e1ba45835763676b2"
  end

  depends_on "krb5"
  depends_on "openssl@4"
  depends_on "shivammathur/extensions/imap-uw"

  def install
    Dir.chdir "imap-#{version}"
    inreplace "php_imap.c", "0, Z_L(0)", "Z_L(0)"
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
