# typed: true
# frozen_string_literal: true

require File.expand_path("../Abstract/abstract-php-extension", __dir__)

# Class for Imagick Extension
class ImagickAT87 < AbstractPhpExtension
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

  conflicts_with "gmagick@8.7",
because: "both provide PHP image processing extensions and should not be loaded together"

  bottle do
    root_url "https://ghcr.io/v2/shivammathur/extensions"
    manifest_sha256 "82bb40f5869f90cb574101ded984301e47e99f893044296e6aaeda6a1c5215f1"
    sha256 cellar: :any, arm64_golden_gate: "8ca192cd49da95103a90a0747260f8f6f0023bdc6ea87272dbe4bce533e8d273"
    sha256 cellar: :any, arm64_tahoe:       "ee799e9d4aeccd385f018df8a7871452efd5fc2dfd133ef83b24c447ca6eeb7c"
    sha256 cellar: :any, arm64_sequoia:     "4a5df2607013dc24675a8d542e04e3bd658dac0bd83cbbc306290462193ac0cc"
    sha256 cellar: :any, arm64_linux:       "2e94bbf0e5305149af536b35d9a9a76755330c0ad255449e2121370bfab24cb8"
    sha256 cellar: :any, x86_64_linux:      "0aa6d5e84b9c08f82ec0af7fffbb7066e0ba7af4c501dff2144b07150c170238"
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
