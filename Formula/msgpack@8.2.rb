# typed: true
# frozen_string_literal: true

require File.expand_path("../Abstract/abstract-php-extension", __dir__)

# Class for Msgpack Extension
class MsgpackAT82 < AbstractPhpExtension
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
    manifest_sha256 "d3145c9c22b8c815146ae40ac1953b613a783a68b655b52cab22e750efceef0e"
    sha256 cellar: :any_skip_relocation, arm64_golden_gate: "fc0428a0aa3de5289a9eed8f053b6fd0ce60b4ad7e51cfad7fa468f5c70f792a"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:       "ef9ed6ef81e1afa350bd975496035b55b7d34da9af20c7056fee44db9fc7d691"
    sha256 cellar: :any_skip_relocation, arm64_sequoia:     "a3885a4047d46b3360678967a865bba2e2d68ee73d3e00f26b6aa7c42b7f5478"
    sha256 cellar: :any,                 arm64_linux:       "b828421c12868addca24dc601ba5b58cd973e4b646cd54af1fa9df86e89e4ec3"
    sha256 cellar: :any,                 x86_64_linux:      "ec528edac2cc8986919dc768b3eb2480024e782d5026d25c2be8bf2f62ab7e57"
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
