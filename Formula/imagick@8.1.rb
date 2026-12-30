# typed: true
# frozen_string_literal: true

require File.expand_path("../Abstract/abstract-php-extension", __dir__)

# Class for Imagick Extension
class ImagickAT81 < AbstractPhpExtension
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

  conflicts_with "gmagick@8.1",
because: "both provide PHP image processing extensions and should not be loaded together"

  bottle do
    root_url "https://ghcr.io/v2/shivammathur/extensions"
    manifest_sha256 "51fc36cf1f90c12da78d0313ddbd29f95eada0bbee0aa50aaae4fd445b98af0f"
    sha256 cellar: :any, arm64_golden_gate: "9bd176000743b96185086d552c03a46e145362a6b034862d2a84a8c02bce2272"
    sha256 cellar: :any, arm64_tahoe:       "80582c2e75994f30c4119d78c967f8f6d7f889540b567f2553d7a75f96ec2484"
    sha256 cellar: :any, arm64_sequoia:     "6f7805b54b6b990f10838f9703ea215e515f5dce5ea56ed5dae093a59d6b17a4"
    sha256 cellar: :any, arm64_linux:       "2d6bb159024613e74f560751e09d34243ddb6e8d615db490163f0bea47889749"
    sha256 cellar: :any, x86_64_linux:      "86a0b9b28f6ca4bd8c4ad1ba97110181480c868945712ba74451e79b805ca097"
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
