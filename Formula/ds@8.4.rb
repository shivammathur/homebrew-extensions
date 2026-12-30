# typed: true
# frozen_string_literal: true

require File.expand_path("../Abstract/abstract-php-extension", __dir__)

# Class for Ds Extension
class DsAT84 < AbstractPhpExtension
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
    manifest_sha256 "9ee4b7164ed1699f4f09cf980274c4b6743e822be30533f263751d9fde29bff2"
    sha256 cellar: :any_skip_relocation, arm64_golden_gate: "72cc94366fe152e760f79bf3731e368d53f49ba22f14bd0761d760e473d9822d"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:       "c60d449c13b221669bc05e4136dadd3724f28fbd4036085a3dc9dec1edf4ac20"
    sha256 cellar: :any_skip_relocation, arm64_sequoia:     "60017d890f7674282421ec8e48e442ffa57c3ffb53f6909b7489a1d699ba1732"
    sha256 cellar: :any,                 arm64_linux:       "3dc9f3f53eebaa28ecdba7c0334ac6a6d021d97761b56027185d5b1a2673aac4"
    sha256 cellar: :any,                 x86_64_linux:      "0875c835c6a2d0414bcbeb5ba6bd97ccc9020a331aceb7f74ea6ea5dcd33f40d"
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
