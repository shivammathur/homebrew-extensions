# typed: true
# frozen_string_literal: true

require File.expand_path("../Abstract/abstract-php-extension", __dir__)

# Class for Snmp Extension
class SnmpAT73 < AbstractPhpExtension
  init
  desc "Snmp PHP extension"
  homepage "https://github.com/php/php-src"
  url "https://github.com/shivammathur/php-src-backports/archive/bf7eb9c3f8027ef781e4e67f5459bc885d735690.tar.gz"
  version "7.3.33"
  sha256 "cfca3fa7269178b51191c861c25a022b57d81e885f408904ffe34e0d4b5d6841"
  revision 3
  head "https://github.com/php/php-src.git", branch: "master"
  license "PHP-3.01"

  bottle do
    root_url "https://ghcr.io/v2/shivammathur/extensions"
    rebuild 5
    manifest_sha256 "2a27a472e8c13dca94a76ebce33a79f1010c17f69e7ff10b87e30acccbb05807"
    sha256 cellar: :any, arm64_golden_gate: "3d93cfc2f24cdb93415c7294c0bf7c106f0f31a2f4bd6a903b6295a197e0c79d"
    sha256 cellar: :any, arm64_tahoe:       "0398e639da22ad1b52569812b254f0bc66f16229c395cb927476112de7833ef0"
    sha256 cellar: :any, arm64_sequoia:     "11b4059a9da7c51b86ddc1fe0f5cfd2426119c4a415343d42ed49aec171d7896"
    sha256 cellar: :any, arm64_linux:       "d8eaf1bdd9b572d02917d485b27cf1bd397c88b1ced05d4731d13d862c2034d8"
    sha256 cellar: :any, x86_64_linux:      "5838173b212c61735b8a7f034791ae7e67615327d4a0bb6763bf7e06638425a8"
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
