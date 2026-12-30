# typed: true
# frozen_string_literal: true

require File.expand_path("../Abstract/abstract-php-extension", __dir__)

# Class for Msgpack Extension
class MsgpackAT73 < AbstractPhpExtension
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
    manifest_sha256 "4f012bdc1a957fa2e057c2c4d43f6abb22c063b4f2556191688699750c711709"
    sha256 cellar: :any_skip_relocation, arm64_golden_gate: "a84816b9adec9114987eccb5e925e67f400b99c5a42c827093e02f8fb339d9d5"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:       "ff8c3b67093a7dad686c534fb235a354b9d3f165ebea63cb09341798d7c02a80"
    sha256 cellar: :any_skip_relocation, arm64_sequoia:     "cc97c6adce8782aa81f028bb55d7f27858d515e4d348db86ec66e83c71511b02"
    sha256 cellar: :any,                 arm64_linux:       "b8135bea33417b0e4cb14625212bc6fb9749c73db05f719a784071ff2ffe4849"
    sha256 cellar: :any,                 x86_64_linux:      "0b0f3b6f42e357a5cea8f6e0d9c0dab74988c6666794e27b0fb18c0ab7f1f081"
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
