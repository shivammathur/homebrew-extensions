# typed: true
# frozen_string_literal: true

require File.expand_path("../Abstract/abstract-php-extension", __dir__)

# Class for Zstd Extension
class ZstdAT86 < AbstractPhpExtension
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
    manifest_sha256 "6915b846fb805e80731af6e58b1418382df37570574f697f66860c5a3a045e97"
    sha256 cellar: :any, arm64_golden_gate: "585189ed04bb93075c3c3102db886bc9066ab8598a7dce3d35d0fc794eaa043f"
    sha256 cellar: :any, arm64_tahoe:       "ab7924b11106e32f4c9210804406faf36585c4611dac9b132790c24862b9c5bb"
    sha256 cellar: :any, arm64_sequoia:     "ee19e61a8a10c33d6fcc3c3b4d536be9f4dd52bf5e19379f534b20aa9a76150a"
    sha256 cellar: :any, arm64_linux:       "ed2016e0d1213d7097e67d805970c86f4d28ecf10c52313b581e3f4b72503ee1"
    sha256 cellar: :any, x86_64_linux:      "d2f9274ae6769e8e4017c6d48069286695abaf0ab967377149191061fd15f07e"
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
