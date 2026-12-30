# typed: true
# frozen_string_literal: true

require File.expand_path("../Abstract/abstract-php-extension", __dir__)

# Class for Imagick Extension
class ImagickAT86 < AbstractPhpExtension
  init
  desc "Imagick PHP extension"
  homepage "https://github.com/Imagick/imagick"
  url "https://pecl.php.net/get/imagick-3.8.1.tgz"
  sha256 "3a3587c0a524c17d0dad9673a160b90cd776e836838474e173b549ed864352ee"
  revision 5
  head "https://github.com/Imagick/imagick.git", branch: "master"
  license "PHP-3.01"

  livecheck do
    url "https://pecl.php.net/rest/r/imagick/allreleases.xml"
    regex(/<v>(\d+\.\d+\.\d+(?:\.\d+)?)(?=<)/i)
  end

  conflicts_with "gmagick@8.6",
because: "both provide PHP image processing extensions and should not be loaded together"

  bottle do
    root_url "https://ghcr.io/v2/shivammathur/extensions"
    manifest_sha256 "7461762e55df45626274deee24e595bf08c26d9d1a90b6b97f6c31b6b9b2de0e"
    sha256 cellar: :any, arm64_golden_gate: "f54543a6400e2e76cd28bcb05f8ba08b722746c5d9c95846ee7676b677723d50"
    sha256 cellar: :any, arm64_tahoe:       "b20d76143ac7bdf5ea504e7210e916b628a393ce94b05c4711ac20f74d15405e"
    sha256 cellar: :any, arm64_sequoia:     "3b535a0799b9e411793921fc6112811af248ec18eab508f565556ceb18e50908"
    sha256 cellar: :any, arm64_linux:       "2c9748d2aa4704001303f4b8dcb8a8a85b55ff47ada713a94488a42df9982a13"
    sha256 cellar: :any, x86_64_linux:      "13bfcbf131798276e94a530bc8700d6ac97d684f3fc07ab7763844d98483de06"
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
