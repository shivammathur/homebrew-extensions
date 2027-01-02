# typed: true
# frozen_string_literal: true

require File.expand_path("../Abstract/abstract-php-extension", __dir__)

# Class for Imagick Extension
class ImagickAT86 < AbstractPhpExtension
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

  conflicts_with "gmagick@8.6",
because: "both provide PHP image processing extensions and should not be loaded together"

  bottle do
    root_url "https://ghcr.io/v2/shivammathur/extensions"
    manifest_sha256 "ea751a914adc2eb8c238779d11e50b1cc2820a1ab64a581358f723c16385dd4a"
    sha256 cellar: :any, arm64_golden_gate: "6bb931d1235168f7845ab88a6fb61d71234deb605eb52a1ab84c53c757af5e41"
    sha256 cellar: :any, arm64_tahoe:       "d908ca3057d31c6051432355d89de2edc055360d1f159229f54cd480df4ddc6d"
    sha256 cellar: :any, arm64_sequoia:     "10846a475ee864b37de62219d5d92eeb530163d2d1da6983993e1169d03ad826"
    sha256 cellar: :any, arm64_linux:       "0669fc92555f7b7c5eda0a5dab6d9a20719e0ba487dc09f4de8b106b1b4f84b5"
    sha256 cellar: :any, x86_64_linux:      "f9893e84d09a3c9ac41496e6e39278adcb5059ef0e4073559ac16a31fb258581"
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
    Dir.chdir "imagick-#{version}"
    safe_phpize
    system "./configure", "--prefix=#{prefix}", phpconfig, *args
    system "make"
    prefix.install "modules/#{extension}.so"
    write_config_file
  end
end
