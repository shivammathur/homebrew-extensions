# typed: true
# frozen_string_literal: true

require File.expand_path("../Abstract/abstract-php-extension", __dir__)

# Class for Phalcon5 Extension
class Phalcon5AT82 < AbstractPhpExtension
  init
  desc "Phalcon5 PHP extension"
  homepage "https://github.com/phalcon/cphalcon"
  url "https://pecl.php.net/get/phalcon-5.25.0.tgz"
  sha256 "b0e84dcd41b7d9647bbce7af1a5467aab8d73d02da4b4ef6c703320dac0b213b"
  revision 1
  head "https://github.com/phalcon/cphalcon.git", branch: "master"
  license "BSD-3-Clause"

  livecheck do
    url "https://pecl.php.net/rest/r/phalcon/allreleases.xml"
    regex(/<v>(\d+\.\d+\.\d+(?:\.\d+)?)(?=<)/i)
  end

  bottle do
    root_url "https://ghcr.io/v2/shivammathur/extensions"
    manifest_sha256 "198be6f2a4f42a83dc8dc6cba4cbcb45f50bbf8aab011056b81180c4b5b1dd7c"
    sha256 cellar: :any_skip_relocation, arm64_golden_gate: "ae29c52f65296efa56b1414af859123022a106088407db81567e4d3b8412c258"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:       "38e217092c8130b1ecc42bef3313b47b5799e6e5ce3b50b2029574a1f956922e"
    sha256 cellar: :any_skip_relocation, arm64_sequoia:     "840823025ac8b86fde3c2dd454e5e7dcf0b22d00d7383092c653150b8fd89994"
    sha256 cellar: :any,                 arm64_linux:       "b30309eeec775950ef2d8b2f71b23b0ff84fb88e8b9b3e3529f96125cf691da4"
    sha256 cellar: :any,                 x86_64_linux:      "4dffa15d7461d10b8f8ea5ecf94fc5650766590d106f83d1ad13d1be267fbdb9"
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
