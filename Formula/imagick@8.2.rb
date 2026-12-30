# typed: true
# frozen_string_literal: true

require File.expand_path("../Abstract/abstract-php-extension", __dir__)

# Class for Imagick Extension
class ImagickAT82 < AbstractPhpExtension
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

  conflicts_with "gmagick@8.2",
because: "both provide PHP image processing extensions and should not be loaded together"

  bottle do
    root_url "https://ghcr.io/v2/shivammathur/extensions"
    manifest_sha256 "3dc88e539e6bfe5406981d1053e261926caa8ff791a4289f0754da063b03af8e"
    sha256 cellar: :any, arm64_golden_gate: "b90e424923c8c9e5a327fe07280e6ce84a881a187dd49799c824242e3bad62e7"
    sha256 cellar: :any, arm64_tahoe:       "e6921bd577e2e2dd7b4ca9466903ea278e1712105232947b9d8b292cb583f21b"
    sha256 cellar: :any, arm64_sequoia:     "09abab7fce278ba2f0bc549dd6121ab611869286fe0f9a2b8a90043b2659f638"
    sha256 cellar: :any, arm64_linux:       "e31639fcdb27a7eca667e70a56e5390daaceb902993a34d58b71f8ae80e9e973"
    sha256 cellar: :any, x86_64_linux:      "b10258db5808b9d1f854af2de9c714ab2a3d88a94862bbadeb661c0a8bd35da1"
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
