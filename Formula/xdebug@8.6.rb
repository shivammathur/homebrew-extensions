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
    rebuild 1
    manifest_sha256 "ad878b13abb9cc01ce392948ecccb501b7ce5e61e7e17e0391293cccf1968bb4"
    sha256 arm64_golden_gate: "12894e0a7819c02e35f20167c4d05a3edab4ae625b3b876638b8d2294fece651"
    sha256 arm64_tahoe:       "439b8c6b216766f955432ce3cd2e82b6f20a1af29ff93ee27d30d545e3ed6e70"
    sha256 arm64_sequoia:     "a3cadabf3bde285409818d8198162085d0dd883f64c51fa44ef48bf50d75e261"
    sha256 arm64_linux:       "63479df3e99e18c7b2c4354028d948e84bc0f9989fb6ba84dddf6038f523fe2a"
    sha256 x86_64_linux:      "e7323d6dcda1c9fdeff6a1f67d06446ce8666bee5e6ee023d853632f438c12dd"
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
