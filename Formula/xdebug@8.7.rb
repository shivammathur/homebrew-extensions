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
  head "https://github.com/xdebug/xdebug.git", branch: "master"
  license "PHP-3.0"

  bottle do
    root_url "https://ghcr.io/v2/shivammathur/extensions"
    manifest_sha256 "3f755ed9acdec697a7b29a7534657fb7da0684f3a71cf1fc3a8c02769a9750cc"
    sha256 arm64_golden_gate: "58b27add8fa5f539253f1e7c9472dcb3162462b02c969b3dc9b97583ff5ec4cd"
    sha256 arm64_tahoe:       "c80ce81ed4f8bb25cc1401adbc300d6aa468bd9f646dc6ae32af854fcd684b51"
    sha256 arm64_sequoia:     "fc8dbb42bf84c8960743d6301ff15c8215110153b73bfedd174f96225c16093e"
    sha256 arm64_linux:       "2fe870f20e77d3e07b6b520636dc9e7866267c89ab7665d7a820ac3ae3e6a6b5"
    sha256 x86_64_linux:      "f35e35185139f1dba684e05518ae620aaa897c52859f5b4fc6336461d7f63390"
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
