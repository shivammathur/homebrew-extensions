# typed: true
# frozen_string_literal: true

require File.expand_path("../Abstract/abstract-php-extension", __dir__)

# Class for Ds Extension
class DsAT72 < AbstractPhpExtension
  init
  desc "Ds PHP extension"
  homepage "https://github.com/php-ds/ext-ds"
  url "https://pecl.php.net/get/ds-1.3.0.tgz"
  sha256 "0114b146e1036d75a83cd438200df73db030b5d12b8c687843809d1d0cec91be"
  revision 1
  head "https://github.com/php-ds/ext-ds.git", branch: "master"
  license "MIT"

  bottle do
    root_url "https://ghcr.io/v2/shivammathur/extensions"
    manifest_sha256 "ff13cf186fc2ee0633c0a4faf71a85478c784a6d41b2986fdf3596943a9d3b81"
    sha256 cellar: :any_skip_relocation, arm64_golden_gate: "0d9bb0a32168910288daca5c32fe9bcd72e2d2de1a1ec97933b8936309c19cb9"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:       "e7803d8a5a6aad2118ec9ee2e2c9b21699f033cf165e372aa93830f1833b3bce"
    sha256 cellar: :any_skip_relocation, arm64_sequoia:     "f57f408a63aff67e3b125c69971ddec290da87635fa3643dc66ab64f2510fc0e"
    sha256 cellar: :any,                 arm64_linux:       "58e2a1ecf1c31172d87b7d8593888d50268bc5484bab856dd33b3411dcbe3042"
    sha256 cellar: :any,                 x86_64_linux:      "0ef7548c79f3277bddad5cb8df624dddc79411c412f4798005fff60bda5ad7a3"
  end

  def install
    Dir.chdir "ds-#{version}"
    safe_phpize
    system "./configure", "--prefix=#{prefix}", phpconfig, "--enable-ds"
    system "make"
    prefix.install "modules/#{extension}.so"
    write_config_file
    add_include_files
  end
end
