# typed: true
# frozen_string_literal: true

require File.expand_path("../Abstract/abstract-php-extension", __dir__)

# Class for Msgpack Extension
class MsgpackAT84 < AbstractPhpExtension
  init
  desc "Msgpack PHP extension"
  homepage "https://github.com/msgpack/msgpack-php"
  url "https://pecl.php.net/get/msgpack-3.0.2.tgz"
  sha256 "ed1493e7148da6397c36c4f93df1c34073ff9ab43c9e156ccbdcb3d906d05d1e"
  compatibility_version 1
  head "https://github.com/msgpack/msgpack-php.git", branch: "master"
  license "BSD-3-Clause"

  livecheck do
    url "https://pecl.php.net/rest/r/msgpack/allreleases.xml"
    regex(/<v>(\d+\.\d+\.\d+(?:\.\d+)?)(?=<)/i)
  end

  bottle do
    root_url "https://ghcr.io/v2/shivammathur/extensions"
    manifest_sha256 "859fc1a2f92ebde1cd5f73aeb59f1e80e5c9ae163e05f7376f656e4276c58e2c"
    sha256 cellar: :any_skip_relocation, arm64_golden_gate: "b37f22de57d6514b6f2862365fd42db4136571ce13f4e03cdb9afc0a26bd5e00"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:       "3b93195aa0f00c1b6bf3b7df05b23d2af7f53af40adf7dd544863c429644ae87"
    sha256 cellar: :any_skip_relocation, arm64_sequoia:     "ea6ab04b9c182e0fa8577d2eacdb1c8e75236c463c832bb3284da11611ac49bb"
    sha256 cellar: :any,                 arm64_linux:       "bcabd626d0a6c7dceeedae90db206b128ccfbd36b2a9eb5dcfb773075fffbe36"
    sha256 cellar: :any,                 x86_64_linux:      "3fbb6570d6feb6a0ee726109a1f1e13d1b217f1747223f35a27c5da7a18de64c"
  end

  def install
    Dir.chdir "msgpack-#{version}"
    safe_phpize
    system "./configure", "--prefix=#{prefix}", phpconfig, "--with-msgpack"
    system "make"
    prefix.install "modules/#{extension}.so"
    write_config_file
    add_include_files
  end
end
