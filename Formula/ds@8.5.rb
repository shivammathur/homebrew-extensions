# typed: true
# frozen_string_literal: true

require File.expand_path("../Abstract/abstract-php-extension", __dir__)

# Class for Ds Extension
class DsAT85 < AbstractPhpExtension
  init
  desc "Ds PHP extension"
  homepage "https://github.com/php-ds/ext-ds"
  url "https://pecl.php.net/get/ds-2.0.0.tgz"
  sha256 "52dfed624fbca90ad9e426f7f91a0929db3575a1b8ff6ea0cf2606b7edbc3940"
  revision 1
  head "https://github.com/php-ds/ext-ds.git", branch: "master"
  license "MIT"

  livecheck do
    url "https://pecl.php.net/rest/r/ds/allreleases.xml"
    regex(/<v>(\d+\.\d+\.\d+(?:\.\d+)?)(?=<)/i)
  end

  bottle do
    root_url "https://ghcr.io/v2/shivammathur/extensions"
    manifest_sha256 "dd31ad182d3b67e6a67f3182c094fc8948ac9c3beb8a5b0d02cc08016d860b1a"
    sha256 cellar: :any_skip_relocation, arm64_golden_gate: "38ac626fc0b9f49a541cf397fc7bc164cee4484e78383232166ed76dd8bb0abb"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:       "91bb402f83bdbad568e6a9fb068819ddbede5a59f54df8a2f3315e7f642d5f78"
    sha256 cellar: :any_skip_relocation, arm64_sequoia:     "da5738881ed7129844645abeaca192802b3dcb2810d1559f19ef3c4b53d9935f"
    sha256 cellar: :any,                 arm64_linux:       "8c998142d41b53adc728306bedbc0a5f7030f884cc3b235e42135efc09c62e54"
    sha256 cellar: :any,                 x86_64_linux:      "64e6a6048be5a9a1b3ca340aee5204f07a736b8aa4b9e6956d4694adc7a120d5"
  end

  priority "30"

  def install
    Dir.chdir "ds-#{version}"
    safe_phpize
    system "./configure", "--prefix=#{prefix}", phpconfig, "--enable-ds"
    system "make"
    prefix.install "modules/#{extension}.so"
    write_config_file
    add_include_files
  end
end
