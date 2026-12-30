# typed: true
# frozen_string_literal: true

require File.expand_path("../Abstract/abstract-php-extension", __dir__)

# Class for Phalcon5 Extension
class Phalcon5AT81 < AbstractPhpExtension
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
    manifest_sha256 "814ab1c97f061945b0d6b389b677d398411ffeb5616c5de3f75d35b16a20e8fb"
    sha256 cellar: :any_skip_relocation, arm64_golden_gate: "a1e34c5d19c9f9b59c5666204ba0390c52c5e3e888d6cd6c5e2c054bea29f4a7"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:       "09b66bfeafe5bace8874638f311c8393d15e64ad8d8c3b105aabfdddbea1746e"
    sha256 cellar: :any_skip_relocation, arm64_sequoia:     "ef3046f04c00985d1a8a6fddd1a85541e630e9827e67e6e47221f9ebda2e3d5d"
    sha256 cellar: :any,                 arm64_linux:       "b78b11e40d94c6ff99bf62f88b9b7d4caa4c5c12a1ede34e22fc33f5cedcf97f"
    sha256 cellar: :any,                 x86_64_linux:      "f4422e7f6bafe1c5fc895a2260e9e3e969bafb91fbf4411f981ee789540268b9"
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
