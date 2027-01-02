# typed: true
# frozen_string_literal: true

require File.expand_path("../Abstract/abstract-php-extension", __dir__)

# Class for Imagick Extension
class ImagickAT73 < AbstractPhpExtension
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

  conflicts_with "gmagick@7.3",
because: "both provide PHP image processing extensions and should not be loaded together"

  bottle do
    root_url "https://ghcr.io/v2/shivammathur/extensions"
    manifest_sha256 "5aa452bf1de29d1a6688faa2dab12c219fadbdf2294bfafebc84b33b38e43489"
    sha256 cellar: :any, arm64_golden_gate: "455d53ef255c22121ec89d96eed8717e07edd298e0f672feb2bd5d091d45fdcf"
    sha256 cellar: :any, arm64_tahoe:       "4bc25a056ff7863f0e06a54e554fcf7558268cf9186a0e5af7909bdda697d7d2"
    sha256 cellar: :any, arm64_sequoia:     "b2ce69216fa34c42b103408fc2053eb28f3fb48757bb7e6baee2bc6689a9ad69"
    sha256 cellar: :any, arm64_linux:       "d0d35bc64c444e0dc8714657043af2b989be1313332cd32ced2b94827f898a30"
    sha256 cellar: :any, x86_64_linux:      "57b0df4d0d49c5a9023f1d009dfc32e489dab3330657653392f7d4a614a66704"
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
