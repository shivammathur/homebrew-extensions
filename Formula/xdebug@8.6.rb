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
  version "3.5.0"
  revision 3
  head "https://github.com/xdebug/xdebug.git", branch: "master"
  license "PHP-3.0"

  bottle do
    root_url "https://ghcr.io/v2/shivammathur/extensions"
    rebuild 2
    manifest_sha256 "94a50b118408d9c0f38aadb33b0721248d7dcf88f6535dd8bf377767c7e8704f"
    sha256 arm64_golden_gate: "84f8d0136eabcc93824ab24f50ad80b18489a22ec79bcaca091e73b07308fa85"
    sha256 arm64_tahoe:       "02dadae1b0037946f97b4ac3dfb9a3d5d91151670747fae69294eff1d551f560"
    sha256 arm64_sequoia:     "3d22bd077d703a6232461f78cf46ba42bf042cd29006b3d6006282a38bb7c747"
    sha256 arm64_linux:       "6c25ab434c565f8aefe0b810e781ced4b24342729441f77b0a3a0da8c8142db3"
    sha256 x86_64_linux:      "2e8937f87950a384f70de05406f39d379dde71150a1d541404b257c5fcd881ba"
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
