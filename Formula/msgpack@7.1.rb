# typed: true
# frozen_string_literal: true

require File.expand_path("../Abstract/abstract-php-extension", __dir__)

# Class for Msgpack Extension
class MsgpackAT71 < AbstractPhpExtension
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
    manifest_sha256 "0fcc7cf5e674036b8ddbfabeef01ed17e854fa35bbe5d2d1fca58e86dc66445f"
    sha256 cellar: :any_skip_relocation, arm64_golden_gate: "9908d4599bbbeeea42a10e101dd819ceb77e752bec88f355ad30a6dc48229daf"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:       "324d8e3ed752ce1114d74c97794f2b1cd9d3cdd96b61c3714bb93bbcead9d77f"
    sha256 cellar: :any_skip_relocation, arm64_sequoia:     "406ad5775361386927bcf21ac614118cc7c69c754144ceae4dbf55214be9ddb0"
    sha256 cellar: :any,                 arm64_linux:       "0b75aa5262564679a59cfbf197118b57555dd7da272cdc16b6631971649be952"
    sha256 cellar: :any,                 x86_64_linux:      "4906850a74d3a93bc6f6fe66d79693883a67c779cd5eba02775273ecda5c8aae"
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
