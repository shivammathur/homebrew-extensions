# typed: true
# frozen_string_literal: true

require File.expand_path("../Abstract/abstract-php-extension", __dir__)

# Class for Phalcon5 Extension
class Phalcon5AT84 < AbstractPhpExtension
  init
  desc "Phalcon5 PHP extension"
  homepage "https://github.com/phalcon/cphalcon"
  url "https://pecl.php.net/get/phalcon-5.24.1.tgz"
  sha256 "9f27d7655ec97d67aa1b7da708061cb3f64966e6cf2ae06fdc4cdc838f71b5c3"
  head "https://github.com/phalcon/cphalcon.git", branch: "master"
  license "BSD-3-Clause"

  livecheck do
    url "https://pecl.php.net/rest/r/phalcon/allreleases.xml"
    regex(/<v>(\d+\.\d+\.\d+(?:\.\d+)?)(?=<)/i)
  end

  bottle do
    root_url "https://ghcr.io/v2/shivammathur/extensions"
    manifest_sha256 "ef5d0054d125da8063bdb27439639e45500f9608e75556a4516389ad110969e0"
    sha256 cellar: :any_skip_relocation, arm64_golden_gate: "b3bce2fbee1fa5669e33ba10a68787e723fc3e63e9d1e3f76b0f17cec2c775e5"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:       "6acad70e634498a7de882721aa9a1226d26baf4d21ed1bc44fb932370bbb7cfd"
    sha256 cellar: :any_skip_relocation, arm64_sequoia:     "fc01202c4e1b4019c9618b178c83393c5788b5a5cdce1813486eef270dfa538d"
    sha256 cellar: :any,                 arm64_linux:       "7f60cc9cc58b367685481c02b19873f49396ada2f682a5bf8394f39f79fca09a"
    sha256 cellar: :any,                 x86_64_linux:      "3c3186f6604a035e1a557dc90c82bc8bb01856cdf6dfc93cc0056c1be729b06d"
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
