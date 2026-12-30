# typed: true
# frozen_string_literal: true

require File.expand_path("../Abstract/abstract-php-extension", __dir__)

# Class for Imagick Extension
class ImagickAT80 < AbstractPhpExtension
  init
  desc "Imagick PHP extension"
  homepage "https://github.com/Imagick/imagick"
  url "https://pecl.php.net/get/imagick-3.8.1.tgz"
  sha256 "3a3587c0a524c17d0dad9673a160b90cd776e836838474e173b549ed864352ee"
  revision 3
  head "https://github.com/Imagick/imagick.git", branch: "master"
  license "PHP-3.01"

  livecheck do
    url "https://pecl.php.net/rest/r/imagick/allreleases.xml"
    regex(/<v>(\d+\.\d+\.\d+(?:\.\d+)?)(?=<)/i)
  end

  conflicts_with "gmagick@8.0",
because: "both provide PHP image processing extensions and should not be loaded together"

  bottle do
    root_url "https://ghcr.io/v2/shivammathur/extensions"
    manifest_sha256 "875f02812b3cd4137ec332726a9d101bae29c91da997b9f376146a847a4727ad"
    sha256 cellar: :any, arm64_golden_gate: "cdd15a3fe1df3b9325365f8a873ccaee729780715c05446351d6ccaf1cdd7277"
    sha256 cellar: :any, arm64_tahoe:       "292d1bb8731c468636cf277545946190a2464af592cf10064c19859df484bd44"
    sha256 cellar: :any, arm64_sequoia:     "32c1726ca8f34c5967dbcfa120d45432c97c02c147cb7d4a44eae3ad72edc798"
    sha256 cellar: :any, arm64_linux:       "a97b5c3216a54d5c254060a0a363f3598f876ae62c04774bd38e4aaca53a9ba4"
    sha256 cellar: :any, x86_64_linux:      "84ebb08adeb787b8b6ed10c28a5ce0ffaee0941a4a7f69a68708c9c5be3b5382"
  end

  depends_on "imagemagick"
  depends_on "libomp"

  def install
    args = %W[
      --with-imagick=#{Utils::Path.formula_opt_prefix("imagemagick")}
    ]
    Dir.chdir "imagick-#{version}"
    safe_phpize
    system "./configure", "--prefix=#{prefix}", phpconfig, *args
    system "make"
    prefix.install "modules/#{extension}.so"
    write_config_file
  end
end
