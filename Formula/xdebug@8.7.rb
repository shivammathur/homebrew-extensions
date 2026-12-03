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
  version "3.5.0"
  revision 3
  head "https://github.com/xdebug/xdebug.git", branch: "master"
  license "PHP-3.0"

  bottle do
    root_url "https://ghcr.io/v2/shivammathur/extensions"
    rebuild 1
    manifest_sha256 "c6dad08821203a1ddbd83487314a57c9a1192e7a405d20813e80e84bafb22932"
    sha256 arm64_golden_gate: "bf5f310083349db73b48ad7dd51a7689b7a75eabecc075a9ba38b2e75eb4985c"
    sha256 arm64_tahoe:       "40f00cc2fa0020a528d86ba6b49cff2c167fb45749662ea995116e33307effc9"
    sha256 arm64_sequoia:     "4232a7e7a15db69268e0012faa438a1c08994559fdd430ff40f7160329e3afbe"
    sha256 arm64_linux:       "e7df86d13ad8fcd44746177244fe733d6408e7ae4dc2dbb6ff8b93ce4097750f"
    sha256 x86_64_linux:      "83e6ed71b365d4081648d86cdb8a56e571f01bc1c65b1015230269bfc928aa2e"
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
