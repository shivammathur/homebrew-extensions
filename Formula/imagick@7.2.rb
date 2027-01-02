# typed: true
# frozen_string_literal: true

require File.expand_path("../Abstract/abstract-php-extension", __dir__)

# Class for Imagick Extension
class ImagickAT72 < AbstractPhpExtension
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

  conflicts_with "gmagick@7.2",
because: "both provide PHP image processing extensions and should not be loaded together"

  bottle do
    root_url "https://ghcr.io/v2/shivammathur/extensions"
    manifest_sha256 "44c42e0b08084b02d0962b30745675dc9ee7e6668ae5b97f52fe7e3c99641f73"
    sha256 cellar: :any, arm64_golden_gate: "be39fb3c900ac06d7be80cfebfcb2d00fbe311b879f44cdb0a92076532769948"
    sha256 cellar: :any, arm64_tahoe:       "0e0edd9b9bc6e1ca2e78557f40bd67ac8ec1437b79e8eb05148acf12e5e7fc6b"
    sha256 cellar: :any, arm64_sequoia:     "379839962d1d903397ea1c8f093613f3015489813dfc24717625ff2af0d428e9"
    sha256 cellar: :any, arm64_linux:       "9db77ec73d228f30fc470970f3b9ec04c50f503c2e5b6bc1c9da3e172838aab7"
    sha256 cellar: :any, x86_64_linux:      "3f0b0913d154ec3b11466bd7f848cfac9c8b22bb911237513ac7d89c293c9448"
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
