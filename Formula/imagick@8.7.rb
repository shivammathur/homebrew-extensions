# typed: true
# frozen_string_literal: true

require File.expand_path("../Abstract/abstract-php-extension", __dir__)

# Class for Imagick Extension
class ImagickAT87 < AbstractPhpExtension
  init
  desc "Imagick PHP extension"
  homepage "https://github.com/Imagick/imagick"
  url "https://pecl.php.net/get/imagick-3.8.1.tgz"
  sha256 "3a3587c0a524c17d0dad9673a160b90cd776e836838474e173b549ed864352ee"
  revision 4
  head "https://github.com/Imagick/imagick.git", branch: "master"
  license "PHP-3.01"

  livecheck do
    url "https://pecl.php.net/rest/r/imagick/allreleases.xml"
    regex(/<v>(\d+\.\d+\.\d+(?:\.\d+)?)(?=<)/i)
  end

  conflicts_with "gmagick@8.7",
because: "both provide PHP image processing extensions and should not be loaded together"

  bottle do
    root_url "https://ghcr.io/v2/shivammathur/extensions"
    manifest_sha256 "6e70e5b7079243a1ff920043a657084249a709314553f423e775e9f5d3cd40d8"
    sha256 cellar: :any, arm64_golden_gate: "d8e75599e17bf1c8296628b2115fd854a7b9c7b006692e32ab7dae3f3cf2880d"
    sha256 cellar: :any, arm64_tahoe:       "91511ac43db227990f4bd87e67b8803c6c7158e989c3e85f1236578a58c95af6"
    sha256 cellar: :any, arm64_sequoia:     "47e28c9d96619fbfb406de574c20d06c2c868f75dc22295e7de6d7d150f42a08"
    sha256 cellar: :any, arm64_linux:       "3ae4fed6f62d6352efa1e53b581eab3c67399cab44dadb645c7294d84077e318"
    sha256 cellar: :any, x86_64_linux:      "6fd9e633b336b57c39e71f3ba2a03f6dcf307602d9d2fa01e2b2ff0108bfa65c"
  end

  depends_on "freetype"
  depends_on "imagemagick"
  depends_on "libomp"
  depends_on "libtool"
  depends_on "little-cms2"

  def install
    args = %W[
      --with-imagick=#{Utils::Path.formula_opt_prefix("imagemagick")}
    ]
    ENV.append "CFLAGS", "-Wno-implicit-function-declaration"
    Dir.chdir "imagick-#{version}"
    inreplace "imagick.c", "ext/standard/php_smart_string.h", "Zend/zend_smart_string.h"
    inreplace "imagick.c", "zend_exception_get_default(TSRMLS_C)", "zend_ce_exception"
    inreplace %w[imagick.c imagick_helpers.c], "zval_dtor", "zval_ptr_dtor_nogc"
    inreplace %w[imagick.c php_imagick_defs.h], "XtOffsetOf", "offsetof"
    safe_phpize
    system "./configure", "--prefix=#{prefix}", phpconfig, *args
    system "make"
    prefix.install "modules/#{extension}.so"
    write_config_file
  end
end
