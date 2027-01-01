# typed: true
# frozen_string_literal: true

require File.expand_path("../Abstract/abstract-php-extension", __dir__)

# Class for Imagick Extension
class ImagickAT56 < AbstractPhpExtension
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

  conflicts_with "gmagick@5.6",
because: "both provide PHP image processing extensions and should not be loaded together"

  bottle do
    root_url "https://ghcr.io/v2/shivammathur/extensions"
    manifest_sha256 "c43179b41784bdb029a9639d3e318a3179b3c9f34209f20db1a2f88a560aab22"
    sha256 cellar: :any, arm64_golden_gate: "0b5bf5d75d81a5b8e53791f78348c3ebd794b3a000b49dfdda685717d0805fb0"
    sha256 cellar: :any, arm64_tahoe:       "dc7390b23835035644eb1e2fda4d4343601fcb51350ad249c003e89c3fe3efa4"
    sha256 cellar: :any, arm64_sequoia:     "ff9d58c158f86cb90ca7d796d529a36dbb40dc87f829846a363725015625d012"
    sha256 cellar: :any, arm64_linux:       "0f39d030c6d8aa93fb40d9cde626a28e4a4d383cb005c9f2256373282e8a3fa0"
    sha256 cellar: :any, x86_64_linux:      "f9fc6e6e984a97504bc5f1c3365fcd14a882a07a61f90499d0af982dc19d0c00"
  end

  depends_on "imagemagick"
  depends_on "libomp"

  def install
    args = %W[
      --with-imagick=#{Utils::Path.formula_opt_prefix("imagemagick")}
    ]
    Dir.chdir "imagick-#{version}"
    inreplace "imagick_class.c", "php_imagick_exception_class_entry,\n\t\t\t\t0,",
                               "php_imagick_exception_class_entry,\n\t\t\t\t0 TSRMLS_CC,"
    safe_phpize
    system "./configure", "--prefix=#{prefix}", phpconfig, *args
    system "make"
    prefix.install "modules/#{extension}.so"
    write_config_file
  end
end
