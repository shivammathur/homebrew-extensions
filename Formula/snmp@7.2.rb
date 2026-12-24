# typed: true
# frozen_string_literal: true

require File.expand_path("../Abstract/abstract-php-extension", __dir__)

# Class for Snmp Extension
class SnmpAT72 < AbstractPhpExtension
  init
  desc "Snmp PHP extension"
  homepage "https://github.com/php/php-src"
  url "https://github.com/shivammathur/php-src-backports/archive/755b6d483efc536507f6b7feffaa9c1669782913.tar.gz"
  version "7.2.34"
  sha256 "bac41682100f5e6070fbf36321b6b1b6e96086ece0458844640f15d3617ed929"
  revision 3
  head "https://github.com/php/php-src.git", branch: "master"
  license "PHP-3.01"

  bottle do
    root_url "https://ghcr.io/v2/shivammathur/extensions"
    rebuild 5
    manifest_sha256 "c20e4b72acf7240a65a19e03275062dbd888c29a8d85befa849f33c8e38cb3b7"
    sha256 cellar: :any, arm64_golden_gate: "903834c5dda12256354a039158c4a1d64476e284a01d376bcba72d56756d0eda"
    sha256 cellar: :any, arm64_tahoe:       "7bf95aedfff1a1e18f3be562601d20773356284505b42b15c4512b5b087248d8"
    sha256 cellar: :any, arm64_sequoia:     "0299450c65d5570a0e204d341fe6493b9316cbce252689f11fcdec776468d791"
    sha256 cellar: :any, arm64_linux:       "2e89b969900faf7348f17a81c31256315d5a8c522e4d200a88077bdcd7c2375c"
    sha256 cellar: :any, x86_64_linux:      "49703731ebf254cbfd3075b56984374ae0ed5b8ff5706d4b40b9fb0970333239"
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
