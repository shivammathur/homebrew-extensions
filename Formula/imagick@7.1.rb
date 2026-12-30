# typed: true
# frozen_string_literal: true

require File.expand_path("../Abstract/abstract-php-extension", __dir__)

# Class for Imagick Extension
class ImagickAT71 < AbstractPhpExtension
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

  conflicts_with "gmagick@7.1",
because: "both provide PHP image processing extensions and should not be loaded together"

  bottle do
    root_url "https://ghcr.io/v2/shivammathur/extensions"
    manifest_sha256 "2b859cc17bf1511e770f3c6f52d35f2b4065106777b1974340e751209069e168"
    sha256 cellar: :any, arm64_golden_gate: "1a3d2ecb7783f3fe5b625f608d670b4fdba1b7c811c7b935daa8bef8472cb982"
    sha256 cellar: :any, arm64_tahoe:       "57398585925932e6c5f7fe262377abee7a4f38b9968ced6679bea708ff18cb99"
    sha256 cellar: :any, arm64_sequoia:     "a7bab63309cfcfed0edfc7fa588598f04a171c3174827042c1f91d2e35d05b93"
    sha256 cellar: :any, arm64_linux:       "ffbfb7d2544593b4d7a28860f6bba62856e2dbe2ec3eecb40d33b890242507aa"
    sha256 cellar: :any, x86_64_linux:      "509223e0520d7444a98221b420f64137b772f5bb34242a7e089ac7b62256a2ea"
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
