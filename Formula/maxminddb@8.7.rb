# typed: true
# frozen_string_literal: true

require File.expand_path("../Abstract/abstract-php-extension", __dir__)

# Class for Maxminddb Extension
class MaxminddbAT87 < AbstractPhpExtension
  init
  desc "MaxMind DB Reader PHP extension"
  homepage "https://github.com/maxmind/MaxMind-DB-Reader-php-ext"
  url "https://pecl.php.net/get/maxminddb-1.15.0.tgz"
  sha256 "49412f02d31d28861f56c05f043ed21a1e8c444b53ac47292da502a4d1fdaa2b"
  revision 1
  head "https://github.com/maxmind/MaxMind-DB-Reader-php-ext.git", branch: "main"
  license "Apache-2.0"

  livecheck do
    url "https://pecl.php.net/rest/r/maxminddb/allreleases.xml"
    regex(/<v>(\d+\.\d+\.\d+(?:\.\d+)?)(?=<)/i)
  end

  bottle do
    root_url "https://ghcr.io/v2/shivammathur/extensions"
    manifest_sha256 "96e665b31eb609a798c07e950aed0292a457d3eae8d3aab3af09518b86c00d5f"
    sha256 cellar: :any, arm64_golden_gate: "410b3cb45414b3612924d744b3cb880ddf8bf7230454e279c43acc728406bf7d"
    sha256 cellar: :any, arm64_tahoe:       "0b3a3e1268a087f401240db5243df0c8a409982f7f044b3d225a427ead7c5805"
    sha256 cellar: :any, arm64_sequoia:     "b0372b60e1f05e6c9f38a49b82f0f70ec25fcfa1ffe2d93bc010f7ecb0aa9c1c"
    sha256 cellar: :any, arm64_linux:       "39d4d0e8aca6cfd26cfa3a50f3548c4db739aca372ea5fed7f7223b1d448d0ac"
    sha256 cellar: :any, x86_64_linux:      "bd534dac3bad85e5cbd90eebed78bfe0119755ce11264c908b1dee0514f427cb"
  end

  depends_on "libmaxminddb"

  def install
    Dir.chdir "maxminddb-#{version}/ext"
    safe_phpize
    system "./configure", "--prefix=#{prefix}", phpconfig, "--with-maxminddb"
    system "make"
    prefix.install "modules/#{extension}.so"
    write_config_file
    add_include_files
  end
end
