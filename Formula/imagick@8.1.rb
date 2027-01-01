# typed: true
# frozen_string_literal: true

require File.expand_path("../Abstract/abstract-php-extension", __dir__)

# Class for Imagick Extension
class ImagickAT81 < AbstractPhpExtension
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

  conflicts_with "gmagick@8.1",
because: "both provide PHP image processing extensions and should not be loaded together"

  bottle do
    root_url "https://ghcr.io/v2/shivammathur/extensions"
    manifest_sha256 "7e6fcec7d83f8f40f36260d02c9cfedaeaa91866b28e2993efafe351aa50d2bc"
    sha256 cellar: :any, arm64_golden_gate: "22e435f3a3b127fbd34ae85c3f5559cda46d2b21eed5df12228baf4ff76a9a66"
    sha256 cellar: :any, arm64_tahoe:       "3f2338cc353f2f0d5e508038502bb4e86d0b30010a8d91efc05b747e2ffab6e8"
    sha256 cellar: :any, arm64_sequoia:     "34ef89b199790c84a228fbc3e67695f8a3bf0a054eb1ca2d5e05f0edc95ab65c"
    sha256 cellar: :any, arm64_linux:       "e688ee2fbc81f3dc2c9adb2de099fa35de467fb173fb6a6e25e90222beac8b21"
    sha256 cellar: :any, x86_64_linux:      "03f8c602323e5f44c06c07a88e9464b58bfa8a600d9fb10ea38f6d691d376e84"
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
