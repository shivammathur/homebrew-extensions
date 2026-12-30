# typed: true
# frozen_string_literal: true

require File.expand_path("../Abstract/abstract-php-extension", __dir__)

# Class for Msgpack Extension
class MsgpackAT74 < AbstractPhpExtension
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
    manifest_sha256 "fe4f4a1a361db4c151dacfc2432e64c62ef20566b835c8c6ba72e49f19d69586"
    sha256 cellar: :any_skip_relocation, arm64_golden_gate: "7d42b3642bd7919d47a8d9906f543deea8b54f50ea5f58097157de9cd22fa6c1"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:       "ec9bc7cd397664a82ae45a02129c7f027f9e28a57f39587ecdbba3fa617155ef"
    sha256 cellar: :any_skip_relocation, arm64_sequoia:     "8ba4bee4177293a0d93e178f04732b6f1483dc8f69ddeea6318f71a148f30434"
    sha256 cellar: :any,                 arm64_linux:       "885327b49f6d2489c29a6c67434a3bdf914effe7aeba2b64fcae28fbeb8310d6"
    sha256 cellar: :any,                 x86_64_linux:      "e20dc41ec7013f3c6b41361adfd917ea11534f2ac7c4c9d3c600749310d018ac"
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
