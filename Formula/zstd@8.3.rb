# typed: true
# frozen_string_literal: true

require File.expand_path("../Abstract/abstract-php-extension", __dir__)

# Class for Zstd Extension
class ZstdAT83 < AbstractPhpExtension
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
    manifest_sha256 "b802a5e25270b8b0c425f74f377b64d2a35c76ad5cfe43f8a3274a7ba319a3e7"
    sha256 cellar: :any, arm64_golden_gate: "189fb1c88a4a69a1f5829de56960c984364af8a9853b79407e4447130b7e6ba5"
    sha256 cellar: :any, arm64_tahoe:       "5477a7072fff49b63aef75c033d26164d45327c3d0ae86e63e40539a400c5a1e"
    sha256 cellar: :any, arm64_sequoia:     "dde6d50a31261ff03729d909e06f4053a2f751693d2ac305f4cdd1ada2d44cbf"
    sha256 cellar: :any, arm64_linux:       "622c19658d2bb495af5f1beca7b76cb53cb81ffdfef4e86018bfaa29d4e92af3"
    sha256 cellar: :any, x86_64_linux:      "99b798a4d2633dfbd2303823d8a9e825cfbbb577a726e0aec88e7a624f07a657"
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
