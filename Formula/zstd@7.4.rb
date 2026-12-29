# typed: true
# frozen_string_literal: true

require File.expand_path("../Abstract/abstract-php-extension", __dir__)

# Class for Zstd Extension
class ZstdAT74 < AbstractPhpExtension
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
    manifest_sha256 "fb8dd02afe12fade49e40bc73e9b518ce4d54d93e354a841240957b811dafbc3"
    sha256 cellar: :any, arm64_golden_gate: "7bf5fed46a92b544f768869c0d5495b1bbd024a750efcf1829613af8b25838b3"
    sha256 cellar: :any, arm64_tahoe:       "6148868faff60f88b2ced482091c6f0e02d9c387913302e2435482f9f320ef14"
    sha256 cellar: :any, arm64_sequoia:     "4b8b81c9c819149081e973002157bee58adf6057d52158cd1d4c722ccdcb63d3"
    sha256 cellar: :any, arm64_linux:       "08f31ece70bb09159ceee9fa5a37622ec418d894aca6bacb8dfd8c63fe41a9b2"
    sha256 cellar: :any, x86_64_linux:      "7a9a9abf905b61e81674d9fa7e9f496bc8292a58e427fe9aafa8481ca6d93d0d"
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
