# typed: true
# frozen_string_literal: true

require File.expand_path("../Abstract/abstract-php-extension", __dir__)

# Class for Xdebug Extension
class XdebugAT87 < AbstractPhpExtension
  init
  desc "Xdebug PHP extension"
  homepage "https://github.com/xdebug/xdebug"
  url "https://github.com/xdebug/xdebug/archive/61a5212380bbd6f4f173ac4b869ba43fc8f5168f.tar.gz"
  sha256 "8631c07be81319b21ddf1c345d4ffe6340f32566544b63b5b7617f76cc4b760f"
  version "3.6.0alpha1"
  revision 1
  head "https://github.com/xdebug/xdebug.git", branch: "master"
  license "PHP-3.0"

  bottle do
    root_url "https://ghcr.io/v2/shivammathur/extensions"
    rebuild 1
    manifest_sha256 "7aee22d161cb946b545b9eef50f0c9309a44a0968218bf1a2060f1aef3cff3c7"
    sha256 arm64_golden_gate: "6fe44877e309299fca781ff47fa78bee345dfbfcccee45602628dd73623b3a9e"
    sha256 arm64_tahoe:       "20e922759674443c9027d9bae38a645e704e04fc740925842a0c7a2bdc514e3e"
    sha256 arm64_sequoia:     "79dd9ceb4575c9f3826cb79acc9deb866b6e49e3513c05006571e4c28fd11077"
    sha256 arm64_linux:       "2d4b025f801047130f9100813e307cc20a5264ef052ff568e9abb73ce300946b"
    sha256 x86_64_linux:      "06823ba736778aa31b60af3b31076ed2049235ed147bdd9e18ab3ce9ed9ade1b"
  end

  on_linux do
    depends_on "zlib-ng-compat"
  end

  def install
    inreplace "config.m4" do |s|
      s.gsub! "8.7.0", "8.8.0"
      s.gsub! "80700", "80800"
    end
    inreplace "src/develop/stack.c" do |s|
      s.gsub! "INI_STR((char*) ", "zend_ini_string_literal("
    end
    inreplace "src/lib/usefulstuff.c", "ext/standard/flock_compat.h", "main/flock_compat.h"
    safe_phpize
    system "./configure", "--prefix=#{prefix}", phpconfig, "--enable-xdebug"
    system "make"
    prefix.install "modules/#{extension}.so"
    write_config_file
  end
end
