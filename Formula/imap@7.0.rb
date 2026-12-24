# typed: true
# frozen_string_literal: true

require File.expand_path("../Abstract/abstract-php-extension", __dir__)

# Class for Imap Extension
class ImapAT70 < AbstractPhpExtension
  init
  desc "Imap PHP extension"
  homepage "https://github.com/php/php-src"
  url "https://github.com/shivammathur/php-src-backports/archive/a77ca9178c2ab613e3503ca9cf42327fa737b040.tar.gz"
  version "7.0.33"
  sha256 "a54d091ca0b5959b52ae330fc2a27e5563c772fe172ca4c582e572c67917b158"
  head "https://github.com/shivammathur/php-src-backports.git", branch: "PHP-7.0-security-backports"
  license "PHP-3.01"
  revision 2

  bottle do
    root_url "https://ghcr.io/v2/shivammathur/extensions"
    rebuild 5
    manifest_sha256 "80d4da768e46eeb5ed652dfd2e80bf76e170851d38384b0953e83eb3f264581a"
    sha256 cellar: :any, arm64_golden_gate: "4f99ded0f66ff0fa15964d4979a62ec11c054eb2eae4f2041a20702c585f0ebc"
    sha256 cellar: :any, arm64_tahoe:       "3441552773222150a786477ce74cbbd9657b79acd67ea5c2c370bdde55089435"
    sha256 cellar: :any, arm64_sequoia:     "fd30a80c74ec0a39d0734c47e2fe7936e3001ae812e1c15bda8ab2375b8bcf8e"
    sha256 cellar: :any, arm64_linux:       "4e9fc2ee4cb8ba03e1008858b221d93702df95120183f9170fb36bec8a6234d5"
    sha256 cellar: :any, x86_64_linux:      "c64902e2d491304419b5f2d96314f57d9bba2530716905a1e9050233c2f66d1c"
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
