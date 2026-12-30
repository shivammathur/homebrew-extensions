# typed: true
# frozen_string_literal: true

require File.expand_path("../Abstract/abstract-php-extension", __dir__)

# Class for Msgpack Extension
class MsgpackAT86 < AbstractPhpExtension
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
    manifest_sha256 "61272961ed6d4587ff7944d0a99f60ae99258c725eb88a1fc9c660eeb01831e1"
    sha256 cellar: :any_skip_relocation, arm64_golden_gate: "17d6803c4363d844cc76661de697cd5b2fef294a6abe9ffd2112cfba47b842ce"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:       "11cc7c01b26735b5116342fcbd9c490324614c3c61fea06487e91cca592f1d76"
    sha256 cellar: :any_skip_relocation, arm64_sequoia:     "7071ae55bf9c3d6f4b5090fccbd9e37098ca6e11c2242969eca65d32275f885e"
    sha256 cellar: :any,                 arm64_linux:       "d4c39fa59a83dabfbd1f25fb448ea3ab44916754f98018f2d355ebefa012f852"
    sha256 cellar: :any,                 x86_64_linux:      "90dc226e8c955e13f36727222a79ddfe95ab71fa06642d972a9c7c4224b7b40e"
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
