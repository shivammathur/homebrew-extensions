# typed: true
# frozen_string_literal: true

require File.expand_path("../Abstract/abstract-php-extension", __dir__)

# Class for Zstd Extension
class ZstdAT70 < AbstractPhpExtension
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
    manifest_sha256 "b95e3e9aa9efd79436c8492125578dd18d4001f21a40ab15ba456098b84796fd"
    sha256 cellar: :any, arm64_golden_gate: "15c6ccfe0a48c258291c728c1e7baf16b56ef231575b12c5277ac063f923a62d"
    sha256 cellar: :any, arm64_tahoe:       "0d9284318b6e07e058f5e402a44a3fb97343a1bf4d9d7378d364fe185ca8df98"
    sha256 cellar: :any, arm64_sequoia:     "06a8812617b98ad10f0805c380b602dd8eb53a69ed21106030973b2d9bf0e782"
    sha256 cellar: :any, arm64_linux:       "2febd06aa36291a9352670196883116de882973164458e0324b20cc3cdb5f867"
    sha256 cellar: :any, x86_64_linux:      "c8441470fadec6614a412acaab509f4a0a5dbc7facbe189c39e6c94e9ea0ebdf"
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
