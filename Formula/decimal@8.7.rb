# typed: false
# frozen_string_literal: true

require File.expand_path("../Abstract/abstract-php-extension", __dir__)

# Class for Decimal Extension
class DecimalAT87 < AbstractPhpExtension
  init
  desc "Decimal PHP extension"
  homepage "https://github.com/php-decimal/ext-decimal"
  url "https://pecl.php.net/get/decimal-2.0.1.tgz"
  sha256 "026e30f71016d25f267f9b38ab80a94bed4779e05e9ff5f48d9b08bf1c18d204"
  revision 3
  head "https://github.com/php-decimal/ext-decimal.git", branch: "master"
  license "MIT"

  livecheck do
    url "https://pecl.php.net/rest/r/decimal/stable.txt"
    regex(/^(\d+\.\d+\.\d+)$/i)
  end

  bottle do
    root_url "https://ghcr.io/v2/shivammathur/extensions"
    manifest_sha256 "70d29ea15cf71cc9c21620d4fcb94bc1e1b6ac9b03f0f574862a4cc657ce3e07"
    sha256 cellar: :any, arm64_golden_gate: "12aa226bd11964e20009b3a59fd13ae8d9e0f50695b3a0c54d8fa2ca2af169ab"
    sha256 cellar: :any, arm64_tahoe:       "e196f0c79496c9f91fca1c028e0d9f681c9f78d10e4540cc68cb48931c3623bd"
    sha256 cellar: :any, arm64_sequoia:     "8330399e652e493dcecdc010bb753aac3dc01b1b019b49e406d9e8de54b199fe"
    sha256 cellar: :any, arm64_linux:       "b3c86e172db654e15e87e944816671954b1b3a2f161d615a1c61ff3dadf477da"
    sha256 cellar: :any, x86_64_linux:      "38672c45452939153b8f2d9460de831bb1dd7a42237279a0bc13d3deafc05497"
  end

  depends_on "mpdecimal"

  def install
    args = %W[
      --enable-decimal
      --with-libmpdec-path=#{Utils::Path.formula_opt_prefix("mpdecimal")}
    ]
    Dir.chdir "decimal-#{version}"
    inreplace "php_decimal.c" do |s|
      s.gsub! 'INI_INT("opcache.optimization_level")', 'zend_ini_long_literal("opcache.optimization_level")'
    end
    inreplace "src/params.h", "ZEND_PARSE_PARAMS_THROW", "0"
    safe_phpize
    system "./configure", "--prefix=#{prefix}", phpconfig, *args
    system "make"
    prefix.install "modules/#{extension}.so"
    write_config_file
  end
end
