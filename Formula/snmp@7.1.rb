# typed: true
# frozen_string_literal: true

require File.expand_path("../Abstract/abstract-php-extension", __dir__)

# Class for Snmp Extension
class SnmpAT71 < AbstractPhpExtension
  init
  desc "Snmp PHP extension"
  homepage "https://github.com/php/php-src"
  url "https://github.com/shivammathur/php-src-backports/archive/751a652c6ab96a2a6df14c7061c1a9e4bead307a.tar.gz"
  version "7.1.33"
  sha256 "0962261b8492bd6fa184c666b576e15bafa755bd421778b58260c68959f89864"
  revision 3
  head "https://github.com/php/php-src.git", branch: "master"
  license "PHP-3.01"

  bottle do
    root_url "https://ghcr.io/v2/shivammathur/extensions"
    rebuild 5
    manifest_sha256 "5013aec92c711a8e1580702ba9b7fced87cfc718039d9568177469d5ae2bc2f7"
    sha256 cellar: :any, arm64_golden_gate: "b107caefe1424b9781e3e9269cedb57d5a3dbfef48ce49db03e3ec9ddec6d45c"
    sha256 cellar: :any, arm64_tahoe:       "243288ba001cea6f0371abb19f0c6265ee2dcfd95893118521b4cc3bcbc04948"
    sha256 cellar: :any, arm64_sequoia:     "6e4ee90cf4da94d42da552d9219105b02258b74e5f3e9e6cce23d3663921f9f4"
    sha256 cellar: :any, arm64_linux:       "f36f2a75dc1b970191aa7fb0056b3b3e5cf5ff1dcf851191ff8bc2702ee347ef"
    sha256 cellar: :any, x86_64_linux:      "aa354f7d388201c28da2e0c8df7584f6fec8ada5827ea1f6f440e83f30c21f19"
  end

  depends_on "net-snmp"
  depends_on "openssl@4"

  def install
    # Work around configure issues with Xcode 12
    ENV.append "CFLAGS", "-Wno-incompatible-function-pointer-types"

    args = %W[
      --with-snmp=#{Utils::Path.formula_opt_prefix("net-snmp")}
      --with-openssl-dir=#{Utils::Path.formula_opt_prefix("openssl@4")}
    ]
    Dir.chdir "ext/#{extension}"
    safe_phpize
    system "./configure", "--prefix=#{prefix}", phpconfig, *args
    system "make"
    prefix.install "modules/#{extension}.so"
    write_config_file
    add_include_files
  end
end
