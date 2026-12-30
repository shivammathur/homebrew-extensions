# typed: true
# frozen_string_literal: true

require File.expand_path("../Abstract/abstract-php-extension", __dir__)

# Class for Imagick Extension
class ImagickAT73 < AbstractPhpExtension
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

  conflicts_with "gmagick@7.3",
because: "both provide PHP image processing extensions and should not be loaded together"

  bottle do
    root_url "https://ghcr.io/v2/shivammathur/extensions"
    manifest_sha256 "01c47b601346eba8497a1e751f7cc086fb28cd233eadc637c350f6bbdb646ace"
    sha256 cellar: :any, arm64_golden_gate: "2e1bbdde6b8a970c3750d0130eb395a5a3c0bf19c3a7a212202f46753868630e"
    sha256 cellar: :any, arm64_tahoe:       "41d29c2f28a0d3005f5e533433dedde73ed1430e0c29442a50b7483ffb18999c"
    sha256 cellar: :any, arm64_sequoia:     "76ba94905f70d2376277b3f81efcfc0b4aa8ab565cf4ba67d42581a71dc0a336"
    sha256 cellar: :any, arm64_linux:       "895b1aa62c811ccbebbf4dc2e1421a6b90ed79ac0284008d34189f239d5d5436"
    sha256 cellar: :any, x86_64_linux:      "915d0785afe482ab869aedd8cf0d69ff0f485138fadda93e9ea1ca42a1ce61c1"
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
