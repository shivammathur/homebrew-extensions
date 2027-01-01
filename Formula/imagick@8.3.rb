# typed: true
# frozen_string_literal: true

require File.expand_path("../Abstract/abstract-php-extension", __dir__)

# Class for Imagick Extension
class ImagickAT83 < AbstractPhpExtension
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

  conflicts_with "gmagick@8.3",
because: "both provide PHP image processing extensions and should not be loaded together"

  bottle do
    root_url "https://ghcr.io/v2/shivammathur/extensions"
    manifest_sha256 "08816c738b733124d267245a12a71fdd4cf1e49e0e6d559463eef46e9e3b0760"
    sha256 cellar: :any, arm64_golden_gate: "7fddc482e9331dfb434db8b02cdf3531060ac61fa1a4edcb0f1950e722817d62"
    sha256 cellar: :any, arm64_tahoe:       "a9c31a7ba68f505f2a16a1ff2348b785c5e9d60ccee28a9fb09e2eeb20befb76"
    sha256 cellar: :any, arm64_sequoia:     "e5df6da13798ae5509863411c7a9d38d325ca73930ecb7012c3452748a730b25"
    sha256 cellar: :any, arm64_linux:       "c5edba2f5457a0194e1ddf59a443ee69df23f9fe9354dd26727bf288eda3ed76"
    sha256 cellar: :any, x86_64_linux:      "1cd5e369606aa1584810ca62cc7f417660696a8d3b735c99c1dc167345eca816"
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
