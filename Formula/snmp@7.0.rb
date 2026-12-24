# typed: true
# frozen_string_literal: true

require File.expand_path("../Abstract/abstract-php-extension", __dir__)

# Class for Snmp Extension
class SnmpAT70 < AbstractPhpExtension
  init
  desc "Snmp PHP extension"
  homepage "https://github.com/php/php-src"
  url "https://github.com/shivammathur/php-src-backports/archive/a77ca9178c2ab613e3503ca9cf42327fa737b040.tar.gz"
  version "7.0.33"
  sha256 "a54d091ca0b5959b52ae330fc2a27e5563c772fe172ca4c582e572c67917b158"
  revision 3
  head "https://github.com/php/php-src.git", branch: "master"
  license "PHP-3.01"

  bottle do
    root_url "https://ghcr.io/v2/shivammathur/extensions"
    rebuild 5
    manifest_sha256 "ca8fba731d291216b278da4b69bd7b74534761431768dabe8448253bbb0ac8b0"
    sha256 cellar: :any, arm64_golden_gate: "e2918f1af4312eb11fddf01517f3b399d93bf9b37a476f8c3e7eff16ad0c5804"
    sha256 cellar: :any, arm64_tahoe:       "2849ff9a9f08656932fe5ff54998cc3071cc16766b8597416c0fc08ded3c6dd1"
    sha256 cellar: :any, arm64_sequoia:     "b7e4b3bbd715c0bc52bea22b62a8354b6fd2c51158ae2a486ddd73bf8abadcd7"
    sha256 cellar: :any, arm64_linux:       "51eaacf1d657fa3fd9edebfd21ef74623e7078317aef77677321e5a46765b642"
    sha256 cellar: :any, x86_64_linux:      "d21e96a0c323c8766d2852854b421711c89a748bf6a6f9aa07cd13cd28f480f2"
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
