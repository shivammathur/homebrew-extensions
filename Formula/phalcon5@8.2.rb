# typed: true
# frozen_string_literal: true

require File.expand_path("../Abstract/abstract-php-extension", __dir__)

# Class for Phalcon5 Extension
class Phalcon5AT82 < AbstractPhpExtension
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
    manifest_sha256 "3e97d39cdbae2423dfbf9166a1160d3e94cba80d0c1bd4dbeec1f498b4856519"
    sha256 cellar: :any_skip_relocation, arm64_golden_gate: "4bf47a3b4c034360cff36b71a8c6258b3439ea2a198dac7e3857f271927ef670"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:       "67a4a7e7ba808968faf678997de5f95aba88092435100327aff655d2e3f344e6"
    sha256 cellar: :any_skip_relocation, arm64_sequoia:     "d9a2ae48df602b6e0d405c54b2a5baaa38a056600ce38caeb238a133734c395b"
    sha256 cellar: :any,                 arm64_linux:       "a1c76a0bfd4bd86d55b994272a421662b6d77004853ed0feac4c56e507a3822a"
    sha256 cellar: :any,                 x86_64_linux:      "8d75d8e8ec9003428cc90ae4a818ce2ba2ded7a8c4c29989ae0b20a374adc2eb"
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
