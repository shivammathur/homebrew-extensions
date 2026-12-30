# typed: true
# frozen_string_literal: true

require File.expand_path("../Abstract/abstract-php-extension", __dir__)

# Class for Msgpack Extension
class MsgpackAT72 < AbstractPhpExtension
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
    manifest_sha256 "0feadaf25d5760bf792a7a5eaaa2c09bdd5ae970ac7252c831d56f4e55930726"
    sha256 cellar: :any_skip_relocation, arm64_golden_gate: "87e151f28787c1c7e8385cf8083cfca0cea54d86232cb41be2e4849badb8f525"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:       "2b6deff736619556762096549f23efe7c510b4bed4cd7c63d6cd89f013aa37f7"
    sha256 cellar: :any_skip_relocation, arm64_sequoia:     "2cf1c0e1064670e36a2059e2fbf1d1e63113d3ff3bd3e0301ef38cb23b61c90d"
    sha256 cellar: :any,                 arm64_linux:       "6e3c204eb43489d7551a8f9ddaf36a14edd6f89b7eca269e2a5e90fdaf6d201b"
    sha256 cellar: :any,                 x86_64_linux:      "23530ea01c5666e084e9ea45e7cad3a6e6a99b1da4ed8685fb143ba339a7a84a"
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
