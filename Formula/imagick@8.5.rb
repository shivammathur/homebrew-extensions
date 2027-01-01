# typed: true
# frozen_string_literal: true

require File.expand_path("../Abstract/abstract-php-extension", __dir__)

# Class for Imagick Extension
class ImagickAT85 < AbstractPhpExtension
  init
  desc "Imagick PHP extension"
  homepage "https://github.com/Imagick/imagick"
  url "https://pecl.php.net/get/imagick-3.8.2.tgz"
  sha256 "412005dea370480cbe0ac66b616331d29cbed015f7304bdc1259f6774d9d9948"
  head "https://github.com/Imagick/imagick.git", branch: "master"
  license "PHP-3.01"

  livecheck do
    url "https://pecl.php.net/rest/r/imagick/allreleases.xml"
    regex(/<v>(\d+\.\d+\.\d+(?:\.\d+)?)(?=<)/i)
  end

  conflicts_with "gmagick@8.5",
because: "both provide PHP image processing extensions and should not be loaded together"

  bottle do
    root_url "https://ghcr.io/v2/shivammathur/extensions"
    manifest_sha256 "2b622b68a475a0ce1a511334e238e2333dcec577ffdcc968d992c3780d6c1480"
    sha256 cellar: :any, arm64_golden_gate: "7979b0056463fe4d3d25abd8a6e94d9a585f146a610142d91dde78b0aab906c8"
    sha256 cellar: :any, arm64_tahoe:       "5df3e193fa55b126073544f05f0cf5a3bd27de539b93972d4929ab2a54cde6e2"
    sha256 cellar: :any, arm64_sequoia:     "346d43d26447f9a84c163829eba05aff2e17e3143a865cf22ea98b0ab9fcac0b"
    sha256 cellar: :any, arm64_linux:       "1616f91af86db1412f8b9d3f1365555dac65664b943302822cf9107e12bfc0d3"
    sha256 cellar: :any, x86_64_linux:      "04675962958dbd87349ab50867fade2e91bd9a41ee1664f9b84fb38dbc52234f"
  end

  depends_on "imagemagick"
  depends_on "libomp"

  def install
    args = %W[
      --with-imagick=#{Utils::Path.formula_opt_prefix("imagemagick")}
    ]
    ENV.append "CFLAGS", "-Wno-implicit-function-declaration"
    Dir.chdir "imagick-#{version}"
    inreplace "imagick.c", "ext/standard/php_smart_string.h", "Zend/zend_smart_string.h"
    safe_phpize
    system "./configure", "--prefix=#{prefix}", phpconfig, *args
    system "make"
    prefix.install "modules/#{extension}.so"
    write_config_file
  end
end
