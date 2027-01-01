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
    manifest_sha256 "111d7aa075c43187d05d0ffadef58dd7257152be7cf0fc24495e00c8e42d9819"
    sha256 arm64_golden_gate: "24279aa517ee275c28f42ba6bbe3e4eb4961717db5f325afffd6083c72e4d2ae"
    sha256 arm64_tahoe:       "072e193e97d65aa408b08e3b679dc05f9ccf04ae4c20673b033e6b01d9f2284d"
    sha256 arm64_sequoia:     "acee9031585bb98fb5197d7a8363a13f43ed4ec747c77af9444ddb84135ed967"
    sha256 arm64_linux:       "a615d8a2657fe4854245b9886badfc282c7e3578302a94ae000c9c20ac6bdcb5"
    sha256 x86_64_linux:      "e4ebebe46e7c77a2e47abb50c115a454a7467d729d667506762d86af1f1401ff"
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
