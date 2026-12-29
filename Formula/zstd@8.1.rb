# typed: true
# frozen_string_literal: true

require File.expand_path("../Abstract/abstract-php-extension", __dir__)

# Class for Zstd Extension
class ZstdAT81 < AbstractPhpExtension
  init
  desc "Zstd Extension for PHP"
  homepage "https://github.com/kjdev/php-ext-zstd"
  url "https://pecl.php.net/get/zstd-0.20.0.tgz"
  sha256 "20ec74e4a089d4c819ba94436fc696a6fdcac6a63c2eb8f48e19516ca4d52bbd"
  head "https://github.com/kjdev/php-ext-zstd.git", branch: "master"
  license "MIT"

  livecheck do
    url "https://pecl.php.net/rest/r/zstd/allreleases.xml"
    regex(/<v>(\d+\.\d+\.\d+(?:\.\d+)?)(?=<)/i)
  end

  bottle do
    root_url "https://ghcr.io/v2/shivammathur/extensions"
    manifest_sha256 "ac6f6f72bdd3ac1cfa515ccaf7d792ef504ba23ca889ccd6dcb038f0f09407e8"
    sha256 cellar: :any, arm64_golden_gate: "78aba1ad83e3d3db4227f4407c803189671a56475beacb74344795e90838c446"
    sha256 cellar: :any, arm64_tahoe:       "da11a9e983a96314b11445fed3a59928f271b1fe6a8278f561518453337e853c"
    sha256 cellar: :any, arm64_sequoia:     "674d02e20171ef30b0ff67898a6a3524a0505b7f090b8c4bac68e7b65fa6e8d8"
    sha256 cellar: :any, arm64_linux:       "5e6a12a9f39586bf2b4460d873b09d8286bf1f6a9cb0d212082505ae0dc6ef67"
    sha256 cellar: :any, x86_64_linux:      "edfe7e2dc029a4b4ec2853985fb754da7d76e7beddcb4acddd893732ae783d39"
  end

  depends_on "zstd"

  def install
    Dir.chdir "zstd-#{version}"
    safe_phpize
    system "./configure", "--prefix=#{prefix}", "--with-libzstd", phpconfig
    system "make"
    prefix.install "modules/#{extension}.so"
    write_config_file
    add_include_files
  end
end
