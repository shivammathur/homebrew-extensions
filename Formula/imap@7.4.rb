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
  revision 2

  bottle do
    root_url "https://ghcr.io/v2/shivammathur/extensions"
    rebuild 5
    manifest_sha256 "0c38f1e119d256301468ec693ffa08218b74b7c17de9f088dcc45326a71244d8"
    sha256 cellar: :any, arm64_golden_gate: "8a1b0a7d8478dcfe35d6308fcf945fafd28fdc963aa24bc75804750da02121ad"
    sha256 cellar: :any, arm64_tahoe:       "3c847aa65320a01761c396e4bf6842a5fad61267d13147fbbe9de8e73f13f233"
    sha256 cellar: :any, arm64_sequoia:     "6001215712e14cee468da9d389f16f756fd8d0297f834feb9d7638ebaa958ce3"
    sha256 cellar: :any, arm64_linux:       "a084f3b571a354a5858baa3dcc92988ddf54c0a594e46fc2892d82cda0eeadd1"
    sha256 cellar: :any, x86_64_linux:      "039b65262752c329953eb642ce9747a286dc9b33842975e07e3475cdd4ab1fcc"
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
