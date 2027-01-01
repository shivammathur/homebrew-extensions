# typed: true
# frozen_string_literal: true

require File.expand_path("../Abstract/abstract-php-extension", __dir__)

# Class for Imagick Extension
class ImagickAT70 < AbstractPhpExtension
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

  conflicts_with "gmagick@7.0",
because: "both provide PHP image processing extensions and should not be loaded together"

  bottle do
    root_url "https://ghcr.io/v2/shivammathur/extensions"
    manifest_sha256 "8910bd35d2f73c674c0024011841139b4421170a54d3db6c559c5580172c0b92"
    sha256 cellar: :any, arm64_golden_gate: "5bb3bf222e59ec1ae6e5e9aa8ad14c6aa1d0b9e905d08fbe48802c5d0ca2a944"
    sha256 cellar: :any, arm64_tahoe:       "b48745b1617f9d9e0d5c08f7ddf4f2370ae644f49bd3af2e930fe7ed01eada8e"
    sha256 cellar: :any, arm64_sequoia:     "2367d3f19aa2c7fa8edd0b8bda041513780b05207f8c9d9c9043854cb84b55c6"
    sha256 cellar: :any, arm64_linux:       "285b4585af670e2042e0a0f847906bc120e0eba791dc482add91f13112b4d172"
    sha256 cellar: :any, x86_64_linux:      "0b4ae11cde290dc3d6e119161a1b42718bf1302a611f57021d3e49aa44126b72"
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
