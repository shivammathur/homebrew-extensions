# typed: true
# frozen_string_literal: true

require File.expand_path("../Abstract/abstract-php-extension", __dir__)

# Class for Imap Extension
class ImapAT86 < AbstractPhpExtension
  init
  desc "Imap PHP extension"
  homepage "https://github.com/php/pecl-mail-imap"
  url "https://pecl.php.net/get/imap-1.0.3.tgz"
  sha256 "0c2c0b1f94f299004be996b85a424e3d11ff65ac0a3c980db3213289a4a3faaf"
  revision 5
  head "https://github.com/php/pecl-mail-imap.git", branch: "main"
  license "PHP-3.01"

  livecheck do
    url "https://pecl.php.net/rest/r/imap/allreleases.xml"
    regex(/<v>(\d+\.\d+\.\d+(?:\.\d+)?)(?=<)/i)
  end

  bottle do
    root_url "https://ghcr.io/v2/shivammathur/extensions"
    manifest_sha256 "18d437c0a27584de39ef250a6ff125fcb1d514e522d79b29ac9c0c7a24a0ba9d"
    sha256 cellar: :any, arm64_golden_gate: "6cf5f766f1870aed3e9deb75c4cc3038098163ba0599a63370981c905ca1db70"
    sha256 cellar: :any, arm64_tahoe:       "8843963065c37fafbd8e4eb4b8acc43e1ab92624c529115450527e2cdefe0107"
    sha256 cellar: :any, arm64_sequoia:     "fd629cf8cb29f24eea303ab83d50c6e4d1d9539bfce5497c7be3aa50b8705ab8"
    sha256 cellar: :any, arm64_linux:       "b290e300b16f31c8702a9a5f4b6e05a70f2ca8002ec5cae4672cfe84c1107f8b"
    sha256 cellar: :any, x86_64_linux:      "493ec9cf70fd92b630641d9c46d99fa7f0283da29a392492f0053194884dff39"
  end

  depends_on "krb5"
  depends_on "openssl@4"
  depends_on "shivammathur/extensions/imap-uw"

  def install
    Dir.chdir "imap-#{version}"
    inreplace "php_imap.c", "0, Z_L(0)", "Z_L(0)"
    inreplace "php_imap.c", "INI_STR(", "zend_ini_string_literal("
    inreplace "php_imap.c", "XtOffsetOf", "offsetof"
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
