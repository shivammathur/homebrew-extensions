# typed: true
# frozen_string_literal: true

require File.expand_path("../Abstract/abstract-php-extension", __dir__)

# Class for Imagick Extension
class ImagickAT71 < AbstractPhpExtension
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

  conflicts_with "gmagick@7.1",
because: "both provide PHP image processing extensions and should not be loaded together"

  bottle do
    root_url "https://ghcr.io/v2/shivammathur/extensions"
    manifest_sha256 "122928528dce6750118342e1ddfcd18b031638a4e182763dac57e85220294dae"
    sha256 cellar: :any, arm64_golden_gate: "2c755638b1014ca769679365f154fe7184ce67a76eae5a7b8442f7c2f9b75ebb"
    sha256 cellar: :any, arm64_tahoe:       "40d42b35adeb6c890dc15c4efb2b5d258bea593ab31895b43b13ec92d3389890"
    sha256 cellar: :any, arm64_sequoia:     "b0d6bffcddeef068495224b654ff6830de7f8610da82af105368869b05f2a2df"
    sha256 cellar: :any, arm64_linux:       "a19652db4667a8d16b978924ce8a7fb4e9f4c97006260b0fdb50dcb4b23947df"
    sha256 cellar: :any, x86_64_linux:      "16f9b55b4c74e87fbe6f2a2ba75b56edc3a1ffab279a5f817d2e698711e6c1d3"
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
