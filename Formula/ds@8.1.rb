# typed: true
# frozen_string_literal: true

require File.expand_path("../Abstract/abstract-php-extension", __dir__)

# Class for Ds Extension
class DsAT81 < AbstractPhpExtension
  init
  desc "Ds PHP extension"
  homepage "https://github.com/php-ds/ext-ds"
  url "https://pecl.php.net/get/ds-1.8.0.tgz"
  sha256 "19abac84376399017590e11c08297e6784e332ec7eb26665a55f8818333d73c0"
  revision 1
  head "https://github.com/php-ds/ext-ds.git", branch: "master"
  license "MIT"

  bottle do
    root_url "https://ghcr.io/v2/shivammathur/extensions"
    manifest_sha256 "ef3b053d2f222905c2332b8be208ea6de04663c2d278773b31cb42529286b2c8"
    sha256 cellar: :any_skip_relocation, arm64_golden_gate: "164d56d50a9c9cb931778a519ee1fdc112a5e4a971935168ced1dd4266abb10e"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:       "5cec30b9cd1955c7399a2ea7ce1a438f433821983a9ad119552c275a3959ff79"
    sha256 cellar: :any_skip_relocation, arm64_sequoia:     "46e83a3d19e801afe50096febed408b2b1ac1e75c03f71d12753914753037c2e"
    sha256 cellar: :any,                 arm64_linux:       "82c2b57da1120e6159e311a84d251914736748a2a888f7a4c3db85867d86f411"
    sha256 cellar: :any,                 x86_64_linux:      "c180c1097021d042579c86791223bc02e13246eddd844797b9fd287b245fa457"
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
