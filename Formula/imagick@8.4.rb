# typed: true
# frozen_string_literal: true

require File.expand_path("../Abstract/abstract-php-extension", __dir__)

# Class for Imagick Extension
class ImagickAT84 < AbstractPhpExtension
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

  conflicts_with "gmagick@8.4",
because: "both provide PHP image processing extensions and should not be loaded together"

  bottle do
    root_url "https://ghcr.io/v2/shivammathur/extensions"
    manifest_sha256 "8b53d85b858a7345264287c3756680db353e466d165f4028d083bc9aecad0364"
    sha256 cellar: :any, arm64_golden_gate: "44fbd1295df7d6a513f10e4073c7853be6349b9aa3d151dedb7b2210719be93e"
    sha256 cellar: :any, arm64_tahoe:       "a4035a3de75d21cc2062f3e929e2e72c62d89128a6447090e827bca8223d7eb9"
    sha256 cellar: :any, arm64_sequoia:     "b3302d232622af68698766188a506953f2428f5d8ab7c266f498d7efddcc5003"
    sha256 cellar: :any, arm64_linux:       "080a59979ab112e307eb0464ceed665be37d98056a3d839caf1f190eb52ee719"
    sha256 cellar: :any, x86_64_linux:      "f32d2d9f48f96c8a7ffd2d114da92722cf0540e1f5896dac8a85db0b171673af"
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
