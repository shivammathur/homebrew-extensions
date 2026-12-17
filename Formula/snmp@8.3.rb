# typed: true
# frozen_string_literal: true

require File.expand_path("../Abstract/abstract-php-extension", __dir__)

# Class for Snmp Extension
class SnmpAT83 < AbstractPhpExtension
  init
  desc "Snmp PHP extension"
  homepage "https://github.com/php/php-src"
  url "https://www.php.net/distributions/php-8.3.38.tar.xz"
  sha256 "c66ae4a604629c44af9a702a60961053cbc989c3b1796c5d8f525a5a8f0ea415"
  head "https://github.com/php/php-src.git", branch: "master"
  license "PHP-3.01"

  livecheck do
    url "https://www.php.net/downloads?source=Y"
    regex(/href=.*?php[._-]v?(8\.3(?:\.\d+)*)\.t/i)
  end

  bottle do
    root_url "https://ghcr.io/v2/shivammathur/extensions"
    manifest_sha256 "cfbb74281afc294226559d4498a30aefddea7ae6c893e590777ca2f09301193e"
    sha256 cellar: :any, arm64_golden_gate: "2d9f2c431b6efaa49e1773b28c57dc89437e726a5c99c02663ca6abb80325ff8"
    sha256 cellar: :any, arm64_tahoe:       "159dc411a533a41210ffdd063f42fbbc30f6b6d404d2b6322fdc6f4d4b720740"
    sha256 cellar: :any, arm64_sequoia:     "e0090fe1638d3f46237a81c015427e69b1009768c96064f1f50904b765b84ead"
    sha256 cellar: :any, arm64_linux:       "bdfad9c667406cf3ba631ef31c63e5f0f35d2d9f32795951c30c5ad2bc2dd9f1"
    sha256 cellar: :any, x86_64_linux:      "bfd45062c82325ad883abed1762c50d090434be12cf294295c912beb0aae3824"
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
