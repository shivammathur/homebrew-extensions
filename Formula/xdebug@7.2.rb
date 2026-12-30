# typed: true
# frozen_string_literal: true

require File.expand_path("../Abstract/abstract-php-extension", __dir__)

# Class for Xdebug Extension
class XdebugAT72 < AbstractPhpExtension
  init
  desc "Xdebug PHP extension"
  homepage "https://github.com/xdebug/xdebug"
  url "https://github.com/xdebug/xdebug/archive/3.1.6.tar.gz"
  sha256 "217e05fbe43940fcbfe18e8f15e3e8ded7dd35926b0bee916782d0fffe8dcc53"
  revision 1
  head "https://github.com/xdebug/xdebug.git", branch: "master"
  license "PHP-3.0"

  bottle do
    root_url "https://ghcr.io/v2/shivammathur/extensions"
    manifest_sha256 "a36a1101a9c2f7d01e09d09703d43c8da6fb1160065fa3d43ab7c8287a241297"
    sha256 arm64_golden_gate: "e601b0ff9d53d8aa90a814ca9282b1efd525c1ef0b4e6649ccdd5b60262e3117"
    sha256 arm64_tahoe:       "6b5bd61912bbe9e4254e639a34e0de4750b484d7848b86cbf6ddd65fc3a24c52"
    sha256 arm64_sequoia:     "abed534f859da17fdb1a3c339dc829b66b78dcf1f5c5b9a715c5493410372352"
    sha256 arm64_linux:       "517432e1249649c141429529451dca7f65f3369baa25cf0f76a64eb06e8d4d29"
    sha256 x86_64_linux:      "ec55e90906bde8e015f9e3603b0e0eecb89545fe2a094ac665a5c34bae718728"
  end

  on_linux do
    depends_on "zlib-ng-compat"
  end

  def install
    inreplace "src/develop/develop.h", "xdebug_develop_minit()", "xdebug_develop_minit(INIT_FUNC_ARGS)"
    safe_phpize
    system "./configure", "--prefix=#{prefix}", phpconfig, "--enable-xdebug"
    system "make"
    prefix.install "modules/#{extension}.so"
    write_config_file
  end
end
