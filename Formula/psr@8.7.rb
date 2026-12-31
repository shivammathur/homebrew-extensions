# typed: true
# frozen_string_literal: true

require File.expand_path("../Abstract/abstract-php-extension", __dir__)

class PsrAT87 < AbstractPhpExtension
  init
  desc "PHP extension providing the accepted PSR interfaces "
  homepage "https://github.com/jbboehr/php-psr"
  url "https://pecl.php.net/get/psr-1.2.0.tgz"
  sha256 "9c3d2a0d9770916d86e2bc18dfe6513ad9b2bfe00f0d03c1531ef403bee38ebe"
  revision 3
  head "https://github.com/jbboehr/php-psr.git", branch: "master"
  license "BSD-2-Clause"

  livecheck do
    url "https://pecl.php.net/rest/r/psr/allreleases.xml"
    regex(/<v>(\d+\.\d+\.\d+(?:\.\d+)?)(?=<)/i)
  end

  bottle do
    root_url "https://ghcr.io/v2/shivammathur/extensions"
    manifest_sha256 "9a26230ad75b7947e97341627596ea1b149117b3f83774ff4072efd94ea7d431"
    sha256 cellar: :any_skip_relocation, arm64_golden_gate: "346564ea01396fb412859ebaa45b0d6fdb472f2377eda97e35eb131b3a07ccf9"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:       "6572647beaaa21a356576a54e5b7f94c36d4954394229ba34f0431dc28b5218e"
    sha256 cellar: :any_skip_relocation, arm64_sequoia:     "3536159cf743f5adc335e233bb1de6e1ff7d408b6904a6e859f2588491d49d3b"
    sha256 cellar: :any,                 arm64_linux:       "1d6f54aa7566d8f8dfbb96b231bcb247881d7fac55de44dc571c0b0c011d0d85"
    sha256 cellar: :any,                 x86_64_linux:      "ddec1f7468c6567f7f59e4202e8e72b014a54ada5f018babd225de113d94d25c"
  end

  depends_on "pcre"

  def install
    Dir.chdir "psr-#{version}"
    inreplace "php_psr.h", "ZEND_RETURN_VALUE", "0"
    safe_phpize
    system "./configure", "--prefix=#{prefix}", phpconfig, "--enable-psr"
    system "make"
    prefix.install "modules/psr.so"
    write_config_file
  end
end
