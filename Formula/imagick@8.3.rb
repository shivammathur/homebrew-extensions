# typed: true
# frozen_string_literal: true

require File.expand_path("../Abstract/abstract-php-extension", __dir__)

# Class for Imagick Extension
class ImagickAT83 < AbstractPhpExtension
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

  conflicts_with "gmagick@8.3",
because: "both provide PHP image processing extensions and should not be loaded together"

  bottle do
    root_url "https://ghcr.io/v2/shivammathur/extensions"
    manifest_sha256 "f7afd357f7bb62b799b825ffc62b8cc0f02be95d4d03504fa31a0731e65ba2cf"
    sha256 cellar: :any, arm64_golden_gate: "8cec79bc3ff5349c28a0b91c7dfb58c5f6f2d236288fefab8d5e5431a51eb85b"
    sha256 cellar: :any, arm64_tahoe:       "041bff4959d397b38879669d93dce87961b8cd2721d4cd6262bcc43227b0f3ef"
    sha256 cellar: :any, arm64_sequoia:     "8423d8329feb2214c022895c4f48248c6c5ecef453ed57a99f07069b5c753184"
    sha256 cellar: :any, arm64_linux:       "eb25bba163c214e5b79d8ed867d968df680af5c3923f61fe6a1b4a130822212a"
    sha256 cellar: :any, x86_64_linux:      "1a6fd709c57fa9f935e0971510abebbe2530e545d1b20ef286f433a1810b09f8"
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
