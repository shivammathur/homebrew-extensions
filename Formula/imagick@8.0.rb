# typed: true
# frozen_string_literal: true

require File.expand_path("../Abstract/abstract-php-extension", __dir__)

# Class for Imagick Extension
class ImagickAT80 < AbstractPhpExtension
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

  conflicts_with "gmagick@8.0",
because: "both provide PHP image processing extensions and should not be loaded together"

  bottle do
    root_url "https://ghcr.io/v2/shivammathur/extensions"
    manifest_sha256 "b3f6e5a7cf65d1189c120e3d5293d749a5d0d06b5e6d60db43d790979bc04cca"
    sha256 cellar: :any, arm64_golden_gate: "238b1ca0ebcac5a82cfff082f8b574f6168d10aac0ada449e0c4d5b2706e549c"
    sha256 cellar: :any, arm64_tahoe:       "94f78f02f271a789cb06b4cfd51cf2fc0165a228019092654bacca93203d3628"
    sha256 cellar: :any, arm64_sequoia:     "3cc6503163985d1aa28543047190fae72a2894ba8ff2242ee7811da623a1a0b3"
    sha256 cellar: :any, arm64_linux:       "7d61edda55454473bb128c9f3390c2f71343984a061e7370efbce260b440eb05"
    sha256 cellar: :any, x86_64_linux:      "c937cec6e9e056e9af311e799cc6ad1568c61b742ce507f7c36019a34a9260d7"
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
