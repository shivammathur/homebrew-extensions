# typed: true
# frozen_string_literal: true

require File.expand_path("../Abstract/abstract-php-extension", __dir__)

# Class for Msgpack Extension
class MsgpackAT80 < AbstractPhpExtension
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
    manifest_sha256 "80bb2a7b993765f11bcec8c8f766dad55222f1a8ef27740b080b705c1ace171e"
    sha256 cellar: :any_skip_relocation, arm64_golden_gate: "34da96f73b34eff535ef633eedda4e3a34e1a6eff4819b946a9e0bf42ed1bd05"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:       "2c4b0aa2a696d69572662dd9d562774618685ac67bcb0b79b50c8e50a600cdd7"
    sha256 cellar: :any_skip_relocation, arm64_sequoia:     "e49a61448e7b902205f132eee09b20ddb985bfac0305869113e0ff2b04578493"
    sha256 cellar: :any,                 arm64_linux:       "95ff45ce11fc3f2549b8b7aa626b2dbfe11147d0d3592b7d4c543a5f37905c31"
    sha256 cellar: :any,                 x86_64_linux:      "4c785b49e013a868f2180f21a836012edb7e969f43b2a1958608f6b546f1e289"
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
