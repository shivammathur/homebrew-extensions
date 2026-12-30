# typed: true
# frozen_string_literal: true

require File.expand_path("../Abstract/abstract-php-extension", __dir__)

# Class for Ds Extension
class DsAT70 < AbstractPhpExtension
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
    manifest_sha256 "73242e8f114bcb618ffe70ada876768a03fdab040bd5816393508bd323a1c6a2"
    sha256 cellar: :any_skip_relocation, arm64_golden_gate: "7c500731cb3fcad3f51bc8403e65365c6e193d3366070fb8790a98bd826d659f"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:       "40b1d6d2e12cfc8368bc556525db1ba11297cfbcd06e9427469b03464a14b1c2"
    sha256 cellar: :any_skip_relocation, arm64_sequoia:     "2a5ce98add0025eb53a592a65ce5376fa469540e449def95d20f52a0a237cd01"
    sha256 cellar: :any,                 arm64_linux:       "d76ac65561cb2cdb750c151e60bed418a4e72136ad461aee61c70fe9b5567ddd"
    sha256 cellar: :any,                 x86_64_linux:      "41ee0ebc487c836dada8d44e345d821e9f07b1b5e5a37c06c514cdfa2725efcc"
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
