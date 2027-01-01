# typed: true
# frozen_string_literal: true

require File.expand_path("../Abstract/abstract-php-extension", __dir__)

# Class for Imagick Extension
class ImagickAT74 < AbstractPhpExtension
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

  conflicts_with "gmagick@7.4",
because: "both provide PHP image processing extensions and should not be loaded together"

  bottle do
    root_url "https://ghcr.io/v2/shivammathur/extensions"
    manifest_sha256 "597bffabd557efc8bfb3f54fe5b29bf7e523c77b63bc8f5ba960a6cd5f3593b2"
    sha256 cellar: :any, arm64_golden_gate: "65f950814561b41bd5a96be49e3dbd61a8fb5b914a1d5318e71bd4d84e990b2c"
    sha256 cellar: :any, arm64_tahoe:       "45b8086e92742f47907639b3a14ceac73df3fe70527857305f417110baaab1a9"
    sha256 cellar: :any, arm64_sequoia:     "22ad184203aef9944fd456781cf9b510ccfdc8a1c9b9c4df77255100bf1e93e8"
    sha256 cellar: :any, arm64_linux:       "1238b534070c228be0ecfae906a64dbf1260c3d7d1b16be74a32b9f7b9d4a6a2"
    sha256 cellar: :any, x86_64_linux:      "48a1831ad155274d5782c5d1daab35028ad1b7a82a4d0c77f146c27375eb7d16"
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
