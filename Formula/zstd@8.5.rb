# typed: true
# frozen_string_literal: true

require File.expand_path("../Abstract/abstract-php-extension", __dir__)

# Class for Zstd Extension
class ZstdAT85 < AbstractPhpExtension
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
    manifest_sha256 "5a2bb421d709aab04c4cea69fca083e3eaf95b051c87648fe8f51a7ed514f295"
    sha256 cellar: :any, arm64_golden_gate: "a322bedf68f9fed287bf582f07110a9e280b80168b7fbfa7921278ed3ad78120"
    sha256 cellar: :any, arm64_tahoe:       "e89c89e15f98e1fed1dbc0e43cf261858aa943aaa31dfaf296433b73840868ae"
    sha256 cellar: :any, arm64_sequoia:     "289dea91a48c2e9af7a27878da87bffe84f90dba9906ca17f398b69b9edf334d"
    sha256 cellar: :any, arm64_linux:       "cc06ec0f6ee168c0f86a9828a65f1e53b63db6271c8b366fde0043b2d7e9ff3f"
    sha256 cellar: :any, x86_64_linux:      "da1ae2521d70a6bfc79b6670a38b62a90ebbdf6f85941909120b1ef26e846283"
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
