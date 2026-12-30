# typed: true
# frozen_string_literal: true

require File.expand_path("../Abstract/abstract-php-extension", __dir__)

# Class for Ds Extension
class DsAT82 < AbstractPhpExtension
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
    manifest_sha256 "78de70fcae34ad241a094432c00f4c31001b312f3663bd9ef6c2eaf459933683"
    sha256 cellar: :any_skip_relocation, arm64_golden_gate: "bf06157107e3655cd72fc958296317323b8762dac2e3770c9293dcfe27d6938b"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:       "8cfd7b4cc002f70dbdff611f33e242167f5b5030cd4d11194a2629e9c3957d9f"
    sha256 cellar: :any_skip_relocation, arm64_sequoia:     "b730468c64bc9c71195b30d98fbbb0fcedee2e316b2de099fdf77e48eec7f408"
    sha256 cellar: :any,                 arm64_linux:       "fab771b64c1438be86bb52e95a099d1ea52d0222f6a1329ba7515b94ba69c731"
    sha256 cellar: :any,                 x86_64_linux:      "6c99162d3351ae5cb6d520a2ce423a1a49ac62cf4e82c05231b900e2b0473512"
  end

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
