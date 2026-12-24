# typed: true
# frozen_string_literal: true

require File.expand_path("../Abstract/abstract-php-extension", __dir__)

# Class for Imap Extension
class ImapAT73 < AbstractPhpExtension
  init
  desc "Imap PHP extension"
  homepage "https://github.com/php/php-src"
  url "https://github.com/shivammathur/php-src-backports/archive/bf7eb9c3f8027ef781e4e67f5459bc885d735690.tar.gz"
  version "7.3.33"
  sha256 "cfca3fa7269178b51191c861c25a022b57d81e885f408904ffe34e0d4b5d6841"
  head "https://github.com/shivammathur/php-src-backports.git", branch: "PHP-7.3-security-backports"
  license "PHP-3.01"
  revision 2

  bottle do
    root_url "https://ghcr.io/v2/shivammathur/extensions"
    rebuild 5
    manifest_sha256 "49b1734c71a5cceae552fd0fe27fdb4d127d2fe4c77fd9259fc7e28d02120567"
    sha256 cellar: :any, arm64_golden_gate: "0a50a65edbf4dca94dd334a3aff1d1bf0ee246f7dae8f7e4b48685f37fbb5b95"
    sha256 cellar: :any, arm64_tahoe:       "87524b31b967350bca0a29c012bc3137f4382e97eae2e8d6f7356c087ac3d032"
    sha256 cellar: :any, arm64_sequoia:     "fcc598846d1f9effd219fd48eb8004056ddad2c0e5f917042743bc5e94d4e97b"
    sha256 cellar: :any, arm64_linux:       "cd6a4856c95a71c01d38617091e1c97c71678367ffb46b15e9c135365f1b4d6c"
    sha256 cellar: :any, x86_64_linux:      "a8c463dbbe164b99726ec6e325507d3b45da4a5ccdace55f0bb8dd4768249ac8"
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
