# typed: true
# frozen_string_literal: true

require File.expand_path("../Abstract/abstract-php-extension", __dir__)

# Class for Msgpack Extension
class MsgpackAT81 < AbstractPhpExtension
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
    manifest_sha256 "3f2f541bbc24cbd0ec547b20b0b3734cec57582984267ac2c274bb7d8f94370a"
    sha256 cellar: :any_skip_relocation, arm64_golden_gate: "59f9958c0eacaa1169b777a258ec08cac8a765f9d4c1ae508258d1d7bfac4e64"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:       "a18cb24ce21f5c041387dc3975373e73cbe1e2366beab346583d2f9810745fad"
    sha256 cellar: :any_skip_relocation, arm64_sequoia:     "1824a0e0838043972a4aa6ca9410f8459563133703f3bf209b0624557cf607b3"
    sha256 cellar: :any,                 arm64_linux:       "27a943af91d7f9937cbae92fd239f0b203f190bc40baba902a610a4df57ee7d4"
    sha256 cellar: :any,                 x86_64_linux:      "3d717f61e536707879da59bbba518fdc5af2f031d6d9e9cdddddc6f5b8db109b"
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
