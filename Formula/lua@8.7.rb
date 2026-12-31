# typed: true
# frozen_string_literal: true

require File.expand_path("../Abstract/abstract-php-extension", __dir__)

# Class for Lua Extension
class LuaAT87 < AbstractPhpExtension
  init
  desc "Lua PHP extension"
  homepage "https://github.com/laruence/php-lua"
  url "https://pecl.php.net/get/lua-2.0.7.tgz"
  sha256 "86545e1e09b79e3693dd93f2a5a8f15ea161b5a1928f315c7a27107744ee8772"
  revision 3
  head "https://github.com/laruence/php-lua.git", branch: "master"
  license "PHP-3.01"

  livecheck do
    url "https://pecl.php.net/rest/r/lua/allreleases.xml"
    regex(/<v>(\d+\.\d+\.\d+(?:\.\d+)?)(?=<)/i)
  end

  bottle do
    root_url "https://ghcr.io/v2/shivammathur/extensions"
    manifest_sha256 "27bcdf39c176fc0f2c1b016e8c88f43d6cdcb8a9e55b46a76e97a3154cc1a833"
    sha256 cellar: :any, arm64_golden_gate: "e19a65ac2957259a24776b2c14406bd3d30b525ee92ed2d54664fbd9ea8e71d5"
    sha256 cellar: :any, arm64_tahoe:       "d8421b67519feb77ec2d9af78d6f74cd170bc1b6b3fde05c6f9322c94fb8b8db"
    sha256 cellar: :any, arm64_sequoia:     "2a18ab1545d958b1909a73ddf0dd9204abb2e3e7f317e266e57843f2861c8c86"
    sha256 cellar: :any, arm64_linux:       "157e5513dab90f2fd035ba4425ff06fabecdb8478cc30b506ae4ab10003f3b4a"
    sha256 cellar: :any, x86_64_linux:      "680d981888bd96b3317a23e28026e4c98e48f8d47ab515995ac5a0fe6f63430f"
  end

  depends_on "lua"

  source_directory = "lua-#{stable.version}"

  patch do
    url "https://github.com/laruence/php-lua/commit/f7012e45faf6431e3c45bbfef683a6ec7180d86b.patch?full_index=1"
    sha256 "379d245a7580775734330c3c8806354a4f112f4151902ae887460af6d7596fb3"
    directory source_directory
  end

  patch do
    url "https://github.com/laruence/php-lua/commit/44a0c089cad09e823945adff45c84f29a1f115f5.patch?full_index=1"
    sha256 "34dbb9e24d9e582ea8f43ba72bdb842372aa450abd5cdc54bb68923df43f5885"
    directory source_directory
  end

  def install
    args = %W[
      --with-lua=#{Utils::Path.formula_opt_prefix("lua")}
    ]
    Dir.chdir "lua-#{version}"
    inreplace "config.m4", "include/lua.h", "include/lua/lua.h"
    inreplace "php_lua.h", "include \"l", "include \"lua/l"
    inreplace "lua_closure.c", "include \"l", "include \"lua/l"
    inreplace "lua_closure.c", "lua/lua_closure.h", "lua_closure.h"
    inreplace %w[php_lua.h lua.c lua_closure.c], "XtOffsetOf", "offsetof"
    inreplace "lua.c", "ZVAL_IS_NULL", "Z_ISNULL_P"
    inreplace "lua_closure.c", "zval_dtor", "zval_ptr_dtor_nogc"
    ENV.append "CFLAGS", "-Wno-incompatible-function-pointer-types"
    safe_phpize
    system "./configure", "--prefix=#{prefix}", phpconfig, *args
    system "make"
    prefix.install "modules/#{extension}.so"
    write_config_file
    add_include_files
  end
end
