# typed: true
# frozen_string_literal: true

require File.expand_path("../Abstract/abstract-php-extension", __dir__)

# Class for Zstd Extension
class ZstdAT72 < AbstractPhpExtension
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
    manifest_sha256 "82977e4bbc35689417750ffe131578c3ff4bcc7421102b3e37c6c1487b46a23e"
    sha256 cellar: :any, arm64_golden_gate: "51775758d5f586d5246f1bc31444f3d600106332383f301ab94b9d6ce092f819"
    sha256 cellar: :any, arm64_tahoe:       "4ddff164ce1f06967bb71899d9dd8690b33bde194f1632088d79e178ba354552"
    sha256 cellar: :any, arm64_sequoia:     "b30c23807dc785e72c3950d697a926b71a12e515cf736442b32708a98daf962e"
    sha256 cellar: :any, arm64_linux:       "b89e5ba830e5ac3536da6ff247cbaf59405d48ccca93a1ff27082402d3770ad8"
    sha256 cellar: :any, x86_64_linux:      "46e7e5d54ccc1647aa90c749983a8a6b804e4781304bb17568e8a7d5dc1b727d"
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
