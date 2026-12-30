# typed: true
# frozen_string_literal: true

require File.expand_path("../Abstract/abstract-php-extension", __dir__)

# Class for Imap Extension
class ImapAT82 < AbstractPhpExtension
  init
  desc "Imap PHP extension"
  homepage "https://github.com/php/php-src"
  url "https://www.php.net/distributions/php-8.2.30.tar.xz"
  sha256 "bc90523e17af4db46157e75d0c9ef0b9d0030b0514e62c26ba7b513b8c4eb015"
  revision 2
  head "https://github.com/php/php-src.git", branch: "PHP-8.2"
  license "PHP-3.01"

  bottle do
    root_url "https://ghcr.io/v2/shivammathur/extensions"
    manifest_sha256 "2b9b8340f91dd9cb14c91baf3421628b77fc73614da237ed1d4ea15f377d7648"
    sha256 cellar: :any, arm64_golden_gate: "968ca722dd91d93d4f5521e4c4fafb33417a2e549c3539039718d9aac1e2a7cc"
    sha256 cellar: :any, arm64_tahoe:       "318cea1a7a18a2156416ea2f19efe5d754800d6816ed703965ecab465ecda368"
    sha256 cellar: :any, arm64_sequoia:     "50e1a14a92c92836679e2c31117774abe2c89d05650b83f8a8fc0191aca3024a"
    sha256 cellar: :any, arm64_linux:       "911ef44e889cf22caf5cb965181a922e8d9d99d934b30bdfc37d0299d3bce1f2"
    sha256 cellar: :any, x86_64_linux:      "f3e852ac12506fe46236a8517d9e86a3d2688a805feeec1791afac82da526c66"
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
