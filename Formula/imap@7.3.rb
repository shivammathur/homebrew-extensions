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
  revision 3

  bottle do
    root_url "https://ghcr.io/v2/shivammathur/extensions"
    manifest_sha256 "44f50e530d908536b96ccc62225178d01b99420c11f991732d851646f0d5e586"
    sha256 cellar: :any, arm64_golden_gate: "301c397dfa16753c14ca719992f9effdba486fe3fdfad5b9fa28e563f37366b0"
    sha256 cellar: :any, arm64_tahoe:       "b19e42ee2fd00c488470bef44f95f1b0c534eb6bbe088067b200f1467d877ff8"
    sha256 cellar: :any, arm64_sequoia:     "8c496645f7c6766bcf1f360473da78a4133bbc655b735214c1a38112940177c9"
    sha256 cellar: :any, arm64_linux:       "b47b0e198d20daf0b8ad5ccb617d652a68c3150ebdcb60e15d3944a58f59d6c2"
    sha256 cellar: :any, x86_64_linux:      "f53ecbe15e487edeae394bc17e4b4cc70c7d9aa5294fa7ff35bd27642db12ae5"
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
