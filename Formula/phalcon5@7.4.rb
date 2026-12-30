# typed: true
# frozen_string_literal: true

require File.expand_path("../Abstract/abstract-php-extension", __dir__)

# Class for Phalcon5 Extension
class Phalcon5AT74 < AbstractPhpExtension
  init
  desc "Phalcon5 PHP extension"
  homepage "https://github.com/phalcon/cphalcon"
  url "https://pecl.php.net/get/phalcon-5.4.0.tgz"
  sha256 "47810a0aaa20c1a3cf0a2d7babccfa1870fa0fc78d30cefd45ed808f89d47619"
  revision 1
  head "https://github.com/phalcon/cphalcon.git", branch: "master"
  license "BSD-3-Clause"

  bottle do
    root_url "https://ghcr.io/v2/shivammathur/extensions"
    manifest_sha256 "96a5afeacafd89faa90e80ba67c035d66470056fa33a6ffd01d0e17a72219055"
    sha256 cellar: :any_skip_relocation, arm64_golden_gate: "15ad6485495ea359a1793011b8f70f1643761aa52fd0b28412934ef5ff29598f"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:       "ebf3ffe3785eaff3256a6885a38cc5fc8ae4e402476f623746bafd4412f5bbbb"
    sha256 cellar: :any_skip_relocation, arm64_sequoia:     "095019bf660685e404838839a460106e9e4ccd98094582c6665a0576f5f1d0f7"
    sha256 cellar: :any,                 arm64_linux:       "9512f028fbd44af4e86e6e5868dfbb0de564f12b87952a3c0df32c635234171b"
    sha256 cellar: :any,                 x86_64_linux:      "d848d55d97e9a3b0713f1c2fbd1924141f9cd5756f2f2c0937ab084efdd0d230"
  end

  depends_on "pcre"

  def install
    Dir.chdir "phalcon-#{version}"
    safe_phpize
    system "./configure", "--prefix=#{prefix}", phpconfig, "--enable-phalcon"
    system "make"
    prefix.install "modules/#{extension}.so"
    write_config_file
    add_include_files
  end
end
