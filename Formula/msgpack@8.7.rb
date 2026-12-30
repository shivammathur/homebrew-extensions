# typed: true
# frozen_string_literal: true

require File.expand_path("../Abstract/abstract-php-extension", __dir__)

# Class for Msgpack Extension
class MsgpackAT87 < AbstractPhpExtension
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
    manifest_sha256 "ef3c56c16e49e99e284116862713134de0ae0e264401184472d06dc00f722b1c"
    sha256 cellar: :any_skip_relocation, arm64_golden_gate: "91c65cf3235ba86f5eec3df5fa25c3b393c3cff1c4dfc9928b5601463ce38be8"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:       "a8c8bb3b91407fc7968c08183ed3e2a3cc9752ebaf20c44e3093975391e34305"
    sha256 cellar: :any_skip_relocation, arm64_sequoia:     "a09e4273274839372664d0fde4a983769deed8d26440e8d4169529c409621b1b"
    sha256 cellar: :any,                 arm64_linux:       "2cba5101f0f785af5415dbe41aaca2058dd3aa4e93cebacc69bfaa1228c5e61c"
    sha256 cellar: :any,                 x86_64_linux:      "409967b4651b3fd362acafc11f2a66fe46629ff84d861a17e9b74b801fe7b965"
  end

  def install
    Dir.chdir "msgpack-#{version}"
    inreplace "msgpack_unpack.c" do |s|
      s.gsub! "(PG(unserialize_callback_func) == NULL) ||\n            " \
              "(PG(unserialize_callback_func)[0] == '\\0')",
              "PG(unserialize_callback_func) == NULL"
      s.gsub! "ZVAL_STRING(&user_func, PG(unserialize_callback_func))",
              "ZVAL_STR_COPY(&user_func, PG(unserialize_callback_func))"
    end
    safe_phpize
    system "./configure", "--prefix=#{prefix}", phpconfig, "--with-msgpack"
    system "make"
    prefix.install "modules/#{extension}.so"
    write_config_file
    add_include_files
  end
end
