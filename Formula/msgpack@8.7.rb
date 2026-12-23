# typed: true
# frozen_string_literal: true

require File.expand_path("../Abstract/abstract-php-extension", __dir__)

# Class for Msgpack Extension
class MsgpackAT87 < AbstractPhpExtension
  init
  desc "Msgpack PHP extension"
  homepage "https://github.com/msgpack/msgpack-php"
  url "https://pecl.php.net/get/msgpack-3.0.1.tgz"
  sha256 "e30be355ab79aaea4568692fbd6073fd7c7f50ea8d3cf12edce40fc0c921d868"
  revision 4
  compatibility_version 1
  head "https://github.com/msgpack/msgpack-php.git", branch: "master"
  license "BSD-3-Clause"

  livecheck do
    url "https://pecl.php.net/rest/r/msgpack/allreleases.xml"
    regex(/<v>(\d+\.\d+\.\d+(?:\.\d+)?)(?=<)/i)
  end

  bottle do
    root_url "https://ghcr.io/v2/shivammathur/extensions"
    manifest_sha256 "a9b5ec707249f06c99ff5f2444236b8542f3cb8eee3a61698f977a295032265d"
    sha256 cellar: :any_skip_relocation, arm64_golden_gate: "65346ce2ac99ae8f3e10cdc5d2c6763f5a85919782ecb5535c79d458e8069467"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:       "98abce2273322024b5970422425d9e4aaac6fbfa9f14668a151753f2e9016ef9"
    sha256 cellar: :any_skip_relocation, arm64_sequoia:     "fd74e36e45d23419fd79dc73ab2eded03baa7c0f95613a0858c86ebc44449a63"
    sha256 cellar: :any,                 arm64_linux:       "21af0b465eeb1c6c39ac41a87c21fe31fb3aab4b9375335f918918dc28985b0d"
    sha256 cellar: :any,                 x86_64_linux:      "d32d5a0b3eb88a0543b11390cca794839712e8d92832a48069fdd37d8690e726"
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
