# typed: true
# frozen_string_literal: true

require File.expand_path("../Abstract/abstract-php-extension", __dir__)

# Class for Phalcon5 Extension
class Phalcon5AT83 < AbstractPhpExtension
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
    manifest_sha256 "52f074258d965672641eeeb2259deeef22addc4a06a699dba6126029c492ce0d"
    sha256 cellar: :any_skip_relocation, arm64_golden_gate: "464aadd343eec95c02d25abc98f40b2d2e6d5e40353670286e61985f9120cf4c"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:       "63d748bd46d5705362ead779e397d25165cf5e6cd62da40bf7a1355ac0ce829a"
    sha256 cellar: :any_skip_relocation, arm64_sequoia:     "885d6f644b3da45c8098f23ca700bef7dbf3ee4ad3e79c798d39bc2934524341"
    sha256 cellar: :any,                 arm64_linux:       "34f7a7b9ace96335bb6b7556855f13aed967bb31e0c09ebc505bf564572e206a"
    sha256 cellar: :any,                 x86_64_linux:      "809fc545e9d20493f71e87f500fa58ab7826310920a066bb8500e2d93eb220de"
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
