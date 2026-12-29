# typed: true
# frozen_string_literal: true

require File.expand_path("../Abstract/abstract-php-extension", __dir__)

# Class for Zstd Extension
class ZstdAT73 < AbstractPhpExtension
  init
  desc "Zstd Extension for PHP"
  homepage "https://github.com/kjdev/php-ext-zstd"
  url "https://pecl.php.net/get/zstd-0.20.0.tgz"
  sha256 "20ec74e4a089d4c819ba94436fc696a6fdcac6a63c2eb8f48e19516ca4d52bbd"
  head "https://github.com/kjdev/php-ext-zstd.git", branch: "master"
  license "MIT"

  livecheck do
    url "https://pecl.php.net/rest/r/zstd/allreleases.xml"
    regex(/<v>(\d+\.\d+\.\d+(?:\.\d+)?)(?=<)/i)
  end

  bottle do
    root_url "https://ghcr.io/v2/shivammathur/extensions"
    manifest_sha256 "76aadd010f0fdc54a0ffb8e343badc3949980f87aa5b66e4f06c2d376d136013"
    sha256 cellar: :any, arm64_golden_gate: "c2314430a9de28b9348342e31ce202ec37e1bec70161ef791704e30286e1473a"
    sha256 cellar: :any, arm64_tahoe:       "b6bfadeeade0b7c3c2a2eb31642209f6b144d38cd581545592a2730376a16c1a"
    sha256 cellar: :any, arm64_sequoia:     "66579a2f36438d1117f8da10a06736117bc25c2e7a91f5e75657a1d1fa5407ea"
    sha256 cellar: :any, arm64_linux:       "0ce800a52aaa3667bb503cd8fc359552e9dc3489145447948f0a9964a19f5bb0"
    sha256 cellar: :any, x86_64_linux:      "52f840544a7d5705df5e896a53adb01e09ab3d8150a8924d22e04fcc1860403c"
  end

  depends_on "zstd"

  def install
    Dir.chdir "zstd-#{version}"
    safe_phpize
    system "./configure", "--prefix=#{prefix}", "--with-libzstd", phpconfig
    system "make"
    prefix.install "modules/#{extension}.so"
    write_config_file
    add_include_files
  end
end
