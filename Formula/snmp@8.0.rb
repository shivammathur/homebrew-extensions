# typed: true
# frozen_string_literal: true

require File.expand_path("../Abstract/abstract-php-extension", __dir__)

# Class for Snmp Extension
class SnmpAT80 < AbstractPhpExtension
  init
  desc "Snmp PHP extension"
  homepage "https://github.com/php/php-src"
  url "https://github.com/shivammathur/php-src-backports/archive/27964b7474b63884b8c73239feefb6076919c9b8.tar.gz"
  sha256 "4a0ab4cd5c71d8717f929781cb96903ded9999ec9d7d719d3dcfd3b70602a2ab"
  version "8.0.30"
  revision 2
  head "https://github.com/php/php-src.git", branch: "master"
  license "PHP-3.01"

  bottle do
    root_url "https://ghcr.io/v2/shivammathur/extensions"
    rebuild 5
    manifest_sha256 "4440b4f0f233d6c79f5b8d28b5956c5d49e02b9bad66ea76addd4ab87ca6cd7e"
    sha256 cellar: :any, arm64_golden_gate: "8f7462649b6ff446a061fc620d6fc85b1ce333824a4f202e2e2d4ddb04f6a357"
    sha256 cellar: :any, arm64_tahoe:       "fa8c675d90bd2ed687f05a866c6fe7336d85f3059ea68cda5b48388e4110be78"
    sha256 cellar: :any, arm64_sequoia:     "94d473ea9869207e9e6bb9624aab9b11023fa801c1e62923d1ce5484d79d55fa"
    sha256 cellar: :any, arm64_linux:       "cc4db4bf86ccb911729d30f9b851b19cb74f7b0d31eb37eb8747b007aada7415"
    sha256 cellar: :any, x86_64_linux:      "ad06070b38d127989c007fc1bae6d1f386d20bbc4d85e2cce32d2322c8ffffc4"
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
