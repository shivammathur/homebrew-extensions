# typed: true
# frozen_string_literal: true

require File.expand_path("../Abstract/abstract-php-extension", __dir__)

# Class for Igbinary Extension
class IgbinaryAT87 < AbstractPhpExtension
  init
  desc "Igbinary PHP extension"
  homepage "https://github.com/igbinary/igbinary"
  url "https://github.com/igbinary/igbinary/archive/3.2.16.tar.gz"
  sha256 "941f1cf2ccbecdc1c221dbfae9213439d334be5d490a2f3da2be31e8a00b0cdb"
  revision 4
  compatibility_version 1
  head "https://github.com/igbinary/igbinary.git", branch: "master"
  license "BSD-3-Clause"

  livecheck do
    url :homepage
    strategy :git do |tags|
      semver_tags = tags.map(&:to_s).grep(/^v?\d+(\.\d+)+$/)
      semver_tags.max_by { |tag| Version.new(tag.delete_prefix("v")) }
    end
  end

  bottle do
    root_url "https://ghcr.io/v2/shivammathur/extensions"
    manifest_sha256 "b6b8b395a9f13fe7642fdda8494fed1f86a9671b642aa3a3bfd7e8bbdc65db29"
    sha256 cellar: :any_skip_relocation, arm64_golden_gate: "4e3cb9be0aab024100db9c1bdba55bc1b0f0113d2cec70b47daddb93fc984942"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:       "8f03a12b5394c63c6d981b1fcc279d1856db6d921ae84f949daea8b13700a118"
    sha256 cellar: :any_skip_relocation, arm64_sequoia:     "5a87589daea0aab4127c4e59ec54e8f6ac2d2dd8e600c98bdeacc237cfbf0be6"
    sha256 cellar: :any,                 arm64_linux:       "e47a3e28ff7aa1c4ca17c01fa58bdf13de121dde8ecf4f447e6b986b781bcd42"
    sha256 cellar: :any,                 x86_64_linux:      "774dcad02ecb7953b8bb4129061e8ab52867766d0e0ae50f162f18830b8c01d0"
  end

  def install
    patch_spl_symbols
    safe_phpize
    inreplace "src/php7/php_igbinary.h", "ext/standard/php_smart_string.h", "Zend/zend_smart_string.h"
    inreplace "src/php7/igbinary.c" do |s|
      s.gsub! "zval_dtor", "zval_ptr_dtor_nogc"
      s.gsub! "const char* user_func_name;", "zend_string *user_func_name;"
      s.gsub! "(user_func_name == NULL) || (user_func_name[0] == '\\0')", "user_func_name == NULL"
      s.gsub! "ZVAL_STRING(&user_func, user_func_name)", "ZVAL_STR_COPY(&user_func, user_func_name)"
      s.gsub! "PG(unserialize_callback_func));", "ZSTR_VAL(PG(unserialize_callback_func)));"
    end
    system "./configure", "--prefix=#{prefix}", phpconfig, "--enable-igbinary"
    system "make"
    prefix.install "modules/#{extension}.so"
    write_config_file
    Dir.chdir "src/php7"
    add_include_files
  end
end
