# typed: true
# frozen_string_literal: true

require File.expand_path("../Abstract/abstract-php-extension", __dir__)

# Class for Imagick Extension
class ImagickAT84 < AbstractPhpExtension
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

  conflicts_with "gmagick@8.4",
because: "both provide PHP image processing extensions and should not be loaded together"

  bottle do
    root_url "https://ghcr.io/v2/shivammathur/extensions"
    manifest_sha256 "f60408d9161305901c2193917e27fd0822be1122178feb75498f7b620031c689"
    sha256 cellar: :any, arm64_golden_gate: "69b7eb493a1858e9fe353a9619bcb5985aca009da7fd9f8fde599bbb88c013b1"
    sha256 cellar: :any, arm64_tahoe:       "4a023a913ade5be675aec5beabe5b461c2d192c141a4af4389ff221a26c99183"
    sha256 cellar: :any, arm64_sequoia:     "68057aa9393f45a89b641a4abfd025e986a6fa92d87bf90f8c16e957a9bdb594"
    sha256 cellar: :any, arm64_linux:       "361ba5a24a9a051633838692efb1d6e9a20ad3c2e48a0dfaf0dd6e5dfe09fce4"
    sha256 cellar: :any, x86_64_linux:      "75a007f7c024765508622d7b5343e33f33bfc5a34ca5eefa49a7285c2bdd5886"
  end

  depends_on "imagemagick"
  depends_on "libomp"

  def install
    args = %W[
      --with-imagick=#{Utils::Path.formula_opt_prefix("imagemagick")}
    ]
    ENV.append "CFLAGS", "-Wno-implicit-function-declaration"
    Dir.chdir "imagick-#{version}"
    safe_phpize
    system "./configure", "--prefix=#{prefix}", phpconfig, *args
    system "make"
    prefix.install "modules/#{extension}.so"
    write_config_file
  end
end
