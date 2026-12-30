# typed: true
# frozen_string_literal: true

require File.expand_path("../Abstract/abstract-php-extension", __dir__)

# Class for Msgpack Extension
class MsgpackAT85 < AbstractPhpExtension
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
    manifest_sha256 "590e0df07fe814536c4cb861cd6c599056afaaf44e05c9b4397eabc1a824109a"
    sha256 cellar: :any_skip_relocation, arm64_golden_gate: "97aa4669cce2883ed7e961c4fe66d5fe2cb9bcb4da6c6373308d522103f65fc4"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:       "27a0dc41ba3ed66e9112bac488a1c788ba9f2e353179457bec5b35b7ca0d5b81"
    sha256 cellar: :any_skip_relocation, arm64_sequoia:     "b7969ef32ce654c2e07a70b6de0692f6423ebc40f84bfc2c8c002f6a8b488006"
    sha256 cellar: :any,                 arm64_linux:       "9a5642fe2880fe9b7c1032a9bc525d18d4a6b2afd37161daa7694aa1ea39299c"
    sha256 cellar: :any,                 x86_64_linux:      "b3dcc59e86609d352ae9b6ed967608ec539d341f23eab7f6670c541c79827c02"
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
