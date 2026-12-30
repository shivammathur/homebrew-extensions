# typed: true
# frozen_string_literal: true

require File.expand_path("../Abstract/abstract-php-extension", __dir__)

# Class for Imagick Extension
class ImagickAT56 < AbstractPhpExtension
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

  conflicts_with "gmagick@5.6",
because: "both provide PHP image processing extensions and should not be loaded together"

  bottle do
    root_url "https://ghcr.io/v2/shivammathur/extensions"
    manifest_sha256 "06551a7e16ab340b0dce5f6c58fbcc0348d441da9e6f8f0e04d6fc6004c7ae63"
    sha256 cellar: :any, arm64_golden_gate: "b67a45211dbd6903e8e6347f57339bcf36a00cfd82bd8999fb8ec08f6bc8c261"
    sha256 cellar: :any, arm64_tahoe:       "05f8780f151224415fe090bb2ab1c138eb9f68e6819dd89023b1fb769b63336c"
    sha256 cellar: :any, arm64_sequoia:     "72f86274eee48f1f2411a4ca0d8678109180913381f6120231cbf328bacd944b"
    sha256 cellar: :any, arm64_linux:       "8204412a81fa3504efd5add4af2314d92bebdac2b16a099dd35281152d3a83a2"
    sha256 cellar: :any, x86_64_linux:      "9b8dec08c97488b3164cee5573bc5988dbc962ad3afa97fc4b521c28eff606de"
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
