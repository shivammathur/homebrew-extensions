# typed: true
# frozen_string_literal: true

require File.expand_path("../Abstract/abstract-php-extension", __dir__)

# Class for Zstd Extension
class ZstdAT87 < AbstractPhpExtension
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
    manifest_sha256 "bb5f05bdd3ec98f465ee121c1a56739869ae2f2a8454748b837216b8852c86c5"
    sha256 cellar: :any, arm64_golden_gate: "fe9921ba612a684224b0c1d3ceecb1132acebc9f9c675abd491cf09814eb4543"
    sha256 cellar: :any, arm64_tahoe:       "4dbd8d5dd204ab8da649e2677cf13b8c090432df525cc8d16f4050d4200877e3"
    sha256 cellar: :any, arm64_sequoia:     "4fef4c6a457f4ef43030f6d191bcfe4a4da410526127e98e7d21f005e4411ecb"
    sha256 cellar: :any, arm64_linux:       "09dfe6085a23566962bc791dcc3fb3ddd73fe81b33145f3ea098a00e8a331ce0"
    sha256 cellar: :any, x86_64_linux:      "190b305f42195ff88bb06cc4608bd9f8d0dbaee3f514f5038c0ab332e8a75b53"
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
