# typed: true
# frozen_string_literal: true

require File.expand_path("../Abstract/abstract-php-extension", __dir__)

# Class for Snmp Extension
class SnmpAT56 < AbstractPhpExtension
  init
  desc "Snmp PHP extension"
  homepage "https://github.com/php/php-src"
  url "https://github.com/shivammathur/php-src-backports/archive/04fbf9492ad4e7f443392f7a69622af95e3f1188.tar.gz"
  version "5.6.40"
  sha256 "35083c568742a97aaf77aeed8f7d1934ab79aa4d66f0c1ccaff0cccad3a47499"
  revision 3
  head "https://github.com/php/php-src.git", branch: "master"
  license "PHP-3.01"

  bottle do
    root_url "https://ghcr.io/v2/shivammathur/extensions"
    rebuild 5
    manifest_sha256 "6e3f1f479035561557666903b007959598c6aa6145c7930d4f9b67929dae61c4"
    sha256 cellar: :any, arm64_golden_gate: "cef21624294ef4583b428a603c6bf9e96dcda81ec949c812daca816be65f03f6"
    sha256 cellar: :any, arm64_tahoe:       "b7122da78e181a1c027ac65e80effb552498e6253a4838df00434f86cd79b7ec"
    sha256 cellar: :any, arm64_sequoia:     "49f7adf8b83b872297c275b50eebfaf91e1fb54b89cd7d59ba1206808c975386"
    sha256 cellar: :any, arm64_linux:       "befa5139369262f9b845859886d6008dd14ec1cfea7831ef5bc86021a3231de6"
    sha256 cellar: :any, x86_64_linux:      "93b2bae7e40d3ac8abf1128d4a47a1f6853af5f5cc7e83debda40031fc95e8a5"
  end

  depends_on "net-snmp"
  depends_on "openssl@4"

  def install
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
