# typed: true
# frozen_string_literal: true

require File.expand_path("../Abstract/abstract-php-extension", __dir__)

# Class for Ds Extension
class DsAT74 < AbstractPhpExtension
  init
  desc "Ds PHP extension"
  homepage "https://github.com/php-ds/ext-ds"
  url "https://pecl.php.net/get/ds-1.6.0.tgz"
  sha256 "7c5eaa693e49f43962fa8afa863c51000dc620048dcf9442453c27ca151e291e"
  revision 1
  head "https://github.com/php-ds/ext-ds.git", branch: "master"
  license "MIT"

  bottle do
    root_url "https://ghcr.io/v2/shivammathur/extensions"
    manifest_sha256 "9a31be4e2af31e3a24077631cafdee07d365708480ac59f807ee6f13321a1166"
    sha256 cellar: :any_skip_relocation, arm64_golden_gate: "cac9b091351da6be396cd88dc6247269fb881a2b1b2019487faa278b723f9d8c"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:       "1019bb59912e10504cbfe130439ae1da1798f1a1d5b4054a05a7ab2c8cf44d7a"
    sha256 cellar: :any_skip_relocation, arm64_sequoia:     "d0d368c117bc23ef0ab5e3570fd595318ab55b2c4ba5d2acc535576a06175d5e"
    sha256 cellar: :any,                 arm64_linux:       "aaf565ae0a08d08515d23e9e885afc97e29b8c6725e0b7047be0ac79e4a3289d"
    sha256 cellar: :any,                 x86_64_linux:      "5abe837ffae8d3cb4b868acc8200cfbbd88cf1b172368d899d5f80a24ba8ad89"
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
