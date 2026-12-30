# typed: true
# frozen_string_literal: true

require File.expand_path("../Abstract/abstract-php-extension", __dir__)

# Class for Ds Extension
class DsAT83 < AbstractPhpExtension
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
    manifest_sha256 "e84ed3ee8150f5bb624f8d7befa84343516c384ba3851c3372717b13af196f3d"
    sha256 cellar: :any_skip_relocation, arm64_golden_gate: "20808d0dfab600e3447ea00f53d032eea391cf9712442cc4a9801b59ed8e7006"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:       "35e6b2be411c37a7b697d1d180ef28daf75c3e1983d6e811165e217faa0e3938"
    sha256 cellar: :any_skip_relocation, arm64_sequoia:     "c21af7896d7139bfabf1b2f061162d3c5793a0acaee9fc8650aba644db44e3dc"
    sha256 cellar: :any,                 arm64_linux:       "ae93298340e7303f2217261ded62f7d5ba42dabbb9ca27362d3b8faecf8eb496"
    sha256 cellar: :any,                 x86_64_linux:      "5dfdc716277985ee7d4ef57dd9d0e1683bb319a98337f1b004ab3df0d6545909"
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
