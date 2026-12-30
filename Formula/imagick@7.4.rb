# typed: true
# frozen_string_literal: true

require File.expand_path("../Abstract/abstract-php-extension", __dir__)

# Class for Imagick Extension
class ImagickAT74 < AbstractPhpExtension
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

  conflicts_with "gmagick@7.4",
because: "both provide PHP image processing extensions and should not be loaded together"

  bottle do
    root_url "https://ghcr.io/v2/shivammathur/extensions"
    manifest_sha256 "2ec7d554072e1e3f1919f81e073044b1dba26ed3cf8b41ed4793c6cb3ae6a222"
    sha256 cellar: :any, arm64_golden_gate: "31f53d3eb2bbbd39684285771da4df67bc33aa987f3730444f2518c145a599ee"
    sha256 cellar: :any, arm64_tahoe:       "8fa636910700620701b3c5273007ed453cc27b6f568e87585fedce7925623b71"
    sha256 cellar: :any, arm64_sequoia:     "48a710ddd783a218711b5ecee9f2069be198f29658a13935bb65ab44aba1175c"
    sha256 cellar: :any, arm64_linux:       "74fd21f8629dc362aaae68781e80eafd1309b707f1afa46f07b01456d3d3ea21"
    sha256 cellar: :any, x86_64_linux:      "08a6c67d17f110d1f5e83a8f52da6c050bf5717bf67cedd5db8d53227d10f8c3"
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
