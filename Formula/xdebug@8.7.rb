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
    manifest_sha256 "f711135f8420bcde14e4a133aa34c6cb27e9da6935af519332b750f0ba442192"
    sha256 arm64_golden_gate: "76adba232cfc50ae26f0f868db02d519274dcf4bffad17eade4a6ec794a50e3f"
    sha256 arm64_tahoe:       "6ceaf82a810b9e069acca2d7e659d0c6c23e1a46249435c9e68d84d71091c95d"
    sha256 arm64_sequoia:     "97735865dea0d9e8e9bb34a83e644c1204359c8eb688461cee416fc520e77564"
    sha256 arm64_linux:       "63e6e57639c2509e23bbb14e6903cea8dcc8a02b9ddb1013be48845e410c4a03"
    sha256 x86_64_linux:      "25d0ed3dfa027fa944b278317b21cc90d852ee466272b22453795ba30762578c"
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
