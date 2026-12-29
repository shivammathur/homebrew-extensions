# typed: true
# frozen_string_literal: true

require File.expand_path("../Abstract/abstract-php-extension", __dir__)

# Class for Zstd Extension
class ZstdAT82 < AbstractPhpExtension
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
    manifest_sha256 "9aa5b06d9dc56e2dda7ead26266d1f7be642a1a6584e2da616a1ebc99e1ff62a"
    sha256 cellar: :any, arm64_golden_gate: "175462b3c015883e1276b7b4fc844dcb14e8765fae0f2f269d80108a520efdb8"
    sha256 cellar: :any, arm64_tahoe:       "a5430c52ec63b6b603511df51388ee5f30eb73f8f70d9d8def5f0a9ff47b09a6"
    sha256 cellar: :any, arm64_sequoia:     "dd4cd3d6cc31d95e74ec3a2442bed4445cb7f0faf1bc92ae05c2b7cdc967bc4e"
    sha256 cellar: :any, arm64_linux:       "46177f79d1d094d1a6bc4b164bb2b201fb3eaf2b406ddb1a4b01f98a0c4c8a16"
    sha256 cellar: :any, x86_64_linux:      "293fbd9558a6141c6a5a82c6f5af488182528f551b22083f755b50a3ddb366e8"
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
