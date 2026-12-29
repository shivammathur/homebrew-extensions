# typed: true
# frozen_string_literal: true

require File.expand_path("../Abstract/abstract-php-extension", __dir__)

# Class for Zstd Extension
class ZstdAT71 < AbstractPhpExtension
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
    manifest_sha256 "1cab45f62175374f932e31b21c772827ba0ab13f842a2d2a4b219f96ede78ac8"
    sha256 cellar: :any, arm64_golden_gate: "8c1a45a1530e03c286ef753df66550f17498669479ab06325d3a1ed87004a9d1"
    sha256 cellar: :any, arm64_tahoe:       "8310608994fa1a6d2d95afbd4ac912bac1731e752cd390bab61c81bf65112759"
    sha256 cellar: :any, arm64_sequoia:     "3ce2470db5db17cce511018a1dcde67c2bd2437fc8703783b297522c3be24227"
    sha256 cellar: :any, arm64_linux:       "a5e10cf043286f410d7ee19b02b1626e83c38916b7bc93936610652b3ee558ee"
    sha256 cellar: :any, x86_64_linux:      "7b4fcf81b8d7059b13aa8503d0481bac3ed4201a1522aec48d8510661080f606"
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
