# typed: true
# frozen_string_literal: true

require File.expand_path("../Abstract/abstract-php-extension", __dir__)

# Class for Zstd Extension
class ZstdAT80 < AbstractPhpExtension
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
    manifest_sha256 "554407c9f3d436f87cf19b6a7c499e1b64c2848d32792ac94b914f862d554511"
    sha256 cellar: :any, arm64_golden_gate: "367b20fb6419f393167abdbba1917a02c8f203f4e71bf4a97f1b8a85eec06526"
    sha256 cellar: :any, arm64_tahoe:       "75089bde612aa89c1f1dc4dd86872c03d2d6e235685bc544344943f09a320935"
    sha256 cellar: :any, arm64_sequoia:     "ec651bf2e70313925999dc53b2d2c7b296fdce50ee514bee6999c294d785fc5d"
    sha256 cellar: :any, arm64_linux:       "3fe9f83393cd91a0769109b8c3dffd3f6865f7ce3fda7a37caac6081b78de989"
    sha256 cellar: :any, x86_64_linux:      "bbae941866826411f38b3f925098f23218b25ae9cf2e8e0ae4dd593d5eeaf836"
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
