# typed: true
# frozen_string_literal: true

require File.expand_path("../Abstract/abstract-php-extension", __dir__)

# Class for Imagick Extension
class ImagickAT72 < AbstractPhpExtension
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

  conflicts_with "gmagick@7.2",
because: "both provide PHP image processing extensions and should not be loaded together"

  bottle do
    root_url "https://ghcr.io/v2/shivammathur/extensions"
    manifest_sha256 "f6a6af04129e636b4cd7d24689ee319b729928c4d1aa465d9186ff45ff94b4e9"
    sha256 cellar: :any, arm64_golden_gate: "a50f133503fe194040513c442d91ea767697d1b13d48723d7e172fd4b4737e64"
    sha256 cellar: :any, arm64_tahoe:       "066d66049a301c27a1045f272cec45d7123bc430e0d71ccf8ef03b3a1308c2cf"
    sha256 cellar: :any, arm64_sequoia:     "e7aee4e9bd4e85c0be031a30e0052752008a73e840e228c682593d87b88dd5ed"
    sha256 cellar: :any, arm64_linux:       "38d0af7eb0a731b9600e0f9212b951586feac7ebefaa061a0bdeb3f0724cf21d"
    sha256 cellar: :any, x86_64_linux:      "fb30ca7cc0a097ad1bf98ea0b3355a9786848afdeb1046af14c3b984e1a7c28d"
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
