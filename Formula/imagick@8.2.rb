# typed: true
# frozen_string_literal: true

require File.expand_path("../Abstract/abstract-php-extension", __dir__)

# Class for Imagick Extension
class ImagickAT82 < AbstractPhpExtension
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

  conflicts_with "gmagick@8.2",
because: "both provide PHP image processing extensions and should not be loaded together"

  bottle do
    root_url "https://ghcr.io/v2/shivammathur/extensions"
    manifest_sha256 "40153eaef6dd99aca975bb32e1fa6ab6be31b44565ded6a2407a1f8c13c401e7"
    sha256 cellar: :any, arm64_golden_gate: "dd1e01879424eb5b6399c1afff5e02b65cf6a7f31f53b63891ddd24a381a3095"
    sha256 cellar: :any, arm64_tahoe:       "2e41e4cd1d5b9b828dab046df49c8feeb87c017b83a40ac9f9f28508c53f3839"
    sha256 cellar: :any, arm64_sequoia:     "2fc7bc3a5c29ef8d2ce2c181e7714217b0f9be7a52c0ac7baf7d646921608724"
    sha256 cellar: :any, arm64_linux:       "32ca369febd280802d9d501c061015723acc004b44ce06c06237b0a6d650d43a"
    sha256 cellar: :any, x86_64_linux:      "20327acb442e2355650b2ac0fa5e2ffead48d849bf3706ef2be8027558c5e9ed"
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
