# typed: true
# frozen_string_literal: true

require File.expand_path("../Abstract/abstract-php-extension", __dir__)

# Class for Zstd Extension
class ZstdAT84 < AbstractPhpExtension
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
    manifest_sha256 "d78a8be277dccb41b33305c76c423384e411329094ed011ff4a29b7b6e630c0a"
    sha256 cellar: :any, arm64_golden_gate: "a8dbf78d9767b5f34d839137b5651653c1b41c967c27d30a59c9c16f403289a8"
    sha256 cellar: :any, arm64_tahoe:       "1d6d30565b3bfd16e73f425b88e91b8e77d90cef584c686b0d9182b4a3fef646"
    sha256 cellar: :any, arm64_sequoia:     "71d3e7dfa5c4b0ec3b4590f34a5d5bfd85a1d0da11bda0190698540c1d94c454"
    sha256 cellar: :any, arm64_linux:       "f182651f87a5f51e15a47e60a27719fc7b679ab5a0094256abdb9a006526ffa0"
    sha256 cellar: :any, x86_64_linux:      "dbeafe7f875714082d796d4e0746a654cc98cc4554ddea2423d4a2c07b4bd07a"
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
