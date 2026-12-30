# typed: true
# frozen_string_literal: true

require File.expand_path("../Abstract/abstract-php-extension", __dir__)

# Class for Imagick Extension
class ImagickAT70 < AbstractPhpExtension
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

  conflicts_with "gmagick@7.0",
because: "both provide PHP image processing extensions and should not be loaded together"

  bottle do
    root_url "https://ghcr.io/v2/shivammathur/extensions"
    manifest_sha256 "baa98ed9ca85105e305ccf00061c2631ea9468377c1dce2c45be8c6380c6c335"
    sha256 cellar: :any, arm64_golden_gate: "80290ced71e86ac1426c9de80edf10a0d0d5c93296c1c78bee497bc53807f256"
    sha256 cellar: :any, arm64_tahoe:       "a7b929009ff6e439267133bbec341a3b70850584294b05f07cf75ae7c55c9ec2"
    sha256 cellar: :any, arm64_sequoia:     "d9d3db0610d612dd7ff06bf915790d5f4f79ba4e7e660a354b6038ee5b3964b3"
    sha256 cellar: :any, arm64_linux:       "bae957232d41c3e72ff4dca8933209307abc8d7ede1e9f59efd9c493646595ac"
    sha256 cellar: :any, x86_64_linux:      "58063aa2ba095111c007645f65099f1784b29cda6026a96ae13a82146dd12635"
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
