# typed: true
# frozen_string_literal: true

require File.expand_path("../Abstract/abstract-php-extension", __dir__)

# Class for Phalcon5 Extension
class Phalcon5AT84 < AbstractPhpExtension
  init
  desc "Phalcon5 PHP extension"
  homepage "https://github.com/phalcon/cphalcon"
  url "https://pecl.php.net/get/phalcon-5.25.0.tgz"
  sha256 "b0e84dcd41b7d9647bbce7af1a5467aab8d73d02da4b4ef6c703320dac0b213b"
  revision 1
  head "https://github.com/phalcon/cphalcon.git", branch: "master"
  license "BSD-3-Clause"

  livecheck do
    url "https://pecl.php.net/rest/r/phalcon/allreleases.xml"
    regex(/<v>(\d+\.\d+\.\d+(?:\.\d+)?)(?=<)/i)
  end

  bottle do
    root_url "https://ghcr.io/v2/shivammathur/extensions"
    manifest_sha256 "47f0b99d9bdaeacb959ea9b461d08b069bb4c068d8c9c880954f61d723997144"
    sha256 cellar: :any_skip_relocation, arm64_golden_gate: "de5df83499265694870982bdec8cc258aa713b2bef38d903602660db75ba7c65"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:       "3aa6a042d83779d1633a2a1ab3dde2a4b10b513d36b41a4e3885e0d2c7fba1ed"
    sha256 cellar: :any_skip_relocation, arm64_sequoia:     "219e8a80d62785906061f2a24402377e550004d8ff1db3918834c1ebc9427df0"
    sha256 cellar: :any,                 arm64_linux:       "7786141c4322421dc2e39c8e5dd8aca8017c9681de50f433a81cf7a91ae39366"
    sha256 cellar: :any,                 x86_64_linux:      "d9b2e62fdf5f665f9b0e7d3a62e913039c7163fe4719091dc83bfe6a5c61adf7"
  end

  depends_on "pcre"

  def install
    Dir.chdir "phalcon-#{version}"
    safe_phpize
    system "./configure", "--prefix=#{prefix}", phpconfig, "--enable-phalcon"
    system "make"
    prefix.install "modules/#{extension}.so"
    write_config_file
    add_include_files
  end
end
