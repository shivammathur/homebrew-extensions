# typed: true
# frozen_string_literal: true

require File.expand_path("../Abstract/abstract-php-extension", __dir__)

# Class for Snmp Extension
class SnmpAT74 < AbstractPhpExtension
  init
  desc "Snmp PHP extension"
  homepage "https://github.com/php/php-src"
  url "https://github.com/shivammathur/php-src-backports/archive/16c792ffdee6416b21b9ceea71feb3ea56867647.tar.gz"
  version "7.4.33"
  sha256 "54e333936c57504efa9ebd3eb68c6f6e7b2c45a75488368ceb771bdb6dcbdbd8"
  revision 3
  head "https://github.com/php/php-src.git", branch: "master"
  license "PHP-3.01"

  bottle do
    root_url "https://ghcr.io/v2/shivammathur/extensions"
    rebuild 5
    manifest_sha256 "560b7f5810461dca63476851343128a7be88e4410684e7f87d0419d2905b53e3"
    sha256 cellar: :any, arm64_golden_gate: "0fbc6ad8804af8c9c520c37f901c9ea374d37181309120f335bccffc6af261ba"
    sha256 cellar: :any, arm64_tahoe:       "046a6453113e9fefe34ad7a2f76379e6314966ef87255415e0f4be9ef74dfe54"
    sha256 cellar: :any, arm64_sequoia:     "9612ca0955a98145ee78fe7e3c85c94b93ae588ce85c5f5f764c64fbdbb3aea0"
    sha256 cellar: :any, arm64_linux:       "17a8dad206961b4bf62607140227194b13b08ca6b0fc6b27139284b0c35b036b"
    sha256 cellar: :any, x86_64_linux:      "a806d779e8ef5a50b155183254b2a0ad947e1513ed5be85daed63748e88ba899"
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
