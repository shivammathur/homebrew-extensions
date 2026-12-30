# typed: true
# frozen_string_literal: true

require File.expand_path("../Abstract/abstract-php-extension", __dir__)

# Class for Imap Extension
class ImapAT84 < AbstractPhpExtension
  init
  desc "Imap PHP extension"
  homepage "https://github.com/php/pecl-mail-imap"
  url "https://pecl.php.net/get/imap-1.0.3.tgz"
  sha256 "0c2c0b1f94f299004be996b85a424e3d11ff65ac0a3c980db3213289a4a3faaf"
  revision 2
  head "https://github.com/php/pecl-mail-imap.git", branch: "main"
  license "PHP-3.01"

  livecheck do
    url "https://pecl.php.net/rest/r/imap/allreleases.xml"
    regex(/<v>(\d+\.\d+\.\d+(?:\.\d+)?)(?=<)/i)
  end

  bottle do
    root_url "https://ghcr.io/v2/shivammathur/extensions"
    manifest_sha256 "db8c848a23aa7bb5c004c6388bfa38f1405b32dabd4a71edcf7db48c21baf63d"
    sha256 cellar: :any, arm64_golden_gate: "35005a45cad526d9cc4e143794b17526b5a81c88cf07801014bac02f89dcc061"
    sha256 cellar: :any, arm64_tahoe:       "a5d348720545a0cfdd65640991942a5d60db3fc220dc177afdd0233301b4e33d"
    sha256 cellar: :any, arm64_sequoia:     "88ad873c33f563cf9dd49451a2244eccaa4b9e5d3a50874fa20e5f32495796b4"
    sha256 cellar: :any, arm64_linux:       "369b24e7d1d2eb65e42c9d152282d5567c3e51a6a3e7c30063a90765cf317302"
    sha256 cellar: :any, x86_64_linux:      "fc300a6252adb7aa79d89a8eb109beea24ecd7a64b0038d3cdf381b496fbf01a"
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
