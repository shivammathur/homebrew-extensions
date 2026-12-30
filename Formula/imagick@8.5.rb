# typed: true
# frozen_string_literal: true

require File.expand_path("../Abstract/abstract-php-extension", __dir__)

# Class for Imagick Extension
class ImagickAT85 < AbstractPhpExtension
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

  conflicts_with "gmagick@8.5",
because: "both provide PHP image processing extensions and should not be loaded together"

  bottle do
    root_url "https://ghcr.io/v2/shivammathur/extensions"
    manifest_sha256 "db1af55eb74b839c71e93151268d09352e603ac5b2a73c7581ccc20c964d76fa"
    sha256 cellar: :any, arm64_golden_gate: "b19a568f9569fbb2f858d55e1b1d2c1d4068d4a80b97a56109bdd86a8d2db9b4"
    sha256 cellar: :any, arm64_tahoe:       "4fdf50365b94537c797d7389510e28f5d1bdbdaae63b3cf29ed343a26a525c0d"
    sha256 cellar: :any, arm64_sequoia:     "6364f0878ff9e87bd9d285134e54283332c83fbf44daf0962401db3973d38cbd"
    sha256 cellar: :any, arm64_linux:       "cf020b7afbffa1efb83b831fb5aeac13f99f4df5dc8ec1ffe399216c48520eb5"
    sha256 cellar: :any, x86_64_linux:      "c01bce38cf519ab0ec88aa57143f1f4046978e0a0023cb2db145c28b7a9ac20e"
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
