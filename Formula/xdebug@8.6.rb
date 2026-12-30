# typed: true
# frozen_string_literal: true

require File.expand_path("../Abstract/abstract-php-extension", __dir__)

# Class for Xdebug Extension
class XdebugAT86 < AbstractPhpExtension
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
    manifest_sha256 "50ec1e1fab16ad6c70ded747f28a1106036935f1463196d2da554fc7385d5dc3"
    sha256 arm64_golden_gate: "823ad681dac52178609ad4dd50d6828e989e610676076e2e713fb6b2da4e274d"
    sha256 arm64_tahoe:       "bf030eba12e98850701bb7a44a627a785c89382b29a16c2aa54b51ad9cb3d959"
    sha256 arm64_sequoia:     "137b69b2e7c2d3152a5724b5fa72bd348fd469f604ce08dfc3fced2892b1110e"
    sha256 arm64_linux:       "3408b0b2f12f697cc7dee358463081527f89d1b900a4f48f2596fffbb4e1c040"
    sha256 x86_64_linux:      "4a9c2b35f121ee1ae30bc8fe3bdbb977a5ed8825764ca3aa9cb3b2350d244cc2"
  end

  on_linux do
    depends_on "zlib-ng-compat"
  end

  def install
    inreplace "src/develop/stack.c" do |s|
      s.gsub! "INI_STR((char*) ", "zend_ini_string_literal("
    end
    safe_phpize
    system "./configure", "--prefix=#{prefix}", phpconfig, "--enable-xdebug"
    system "make"
    prefix.install "modules/#{extension}.so"
    write_config_file
  end
end
