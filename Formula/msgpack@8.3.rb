# typed: true
# frozen_string_literal: true

require File.expand_path("../Abstract/abstract-php-extension", __dir__)

# Class for Msgpack Extension
class MsgpackAT83 < AbstractPhpExtension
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
    manifest_sha256 "8621eb08d4830ec7b76c89ca4ae063444e6cc29e90cb8cb6c156a195d6ee602e"
    sha256 cellar: :any_skip_relocation, arm64_golden_gate: "25c1f24772abf25868286f075600726bbd64840ac214616e53ce55fd9a1e58dc"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:       "9fb3d29c0d2b1b0ea2c390e1387a09af4fc35d0e78a300d7f6ce59ce7948f3f8"
    sha256 cellar: :any_skip_relocation, arm64_sequoia:     "764f792719b4a2aa7a45f8e6e7a19317d65769002d5028170040bb5ee3c209ae"
    sha256 cellar: :any,                 arm64_linux:       "20826c7a071bec79d854621862f33aab3a195c0561c5f2e90723428c240c62df"
    sha256 cellar: :any,                 x86_64_linux:      "d15126b36efdf6dd8b0fd4880b8c76ca522a9ce4101d4d568505764129fca0cf"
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
