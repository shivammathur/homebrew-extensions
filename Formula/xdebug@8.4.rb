# typed: true
# frozen_string_literal: true

require File.expand_path("../Abstract/abstract-php-extension", __dir__)

# Class for Xdebug Extension
class XdebugAT84 < AbstractPhpExtension
  init
  desc "Xdebug PHP extension"
  homepage "https://github.com/xdebug/xdebug"
  url "https://github.com/xdebug/xdebug/archive/3.5.3.tar.gz"
  sha256 "954e56021668121ecc50b92d2ad1ce945f22ecf81ffc5bb5835219485b12ef5f"
  revision 1
  head "https://github.com/xdebug/xdebug.git", branch: "master"
  license "PHP-3.0"

  livecheck do
    url :stable
    regex(/^(\d+\.\d+\.\d+)$/)
    strategy :git
  end

  bottle do
    root_url "https://ghcr.io/v2/shivammathur/extensions"
    manifest_sha256 "6088fcb2ef14c0ad9d8ac137ce7c991c6ea7d8b40cc43ab6a41cc08428b5b506"
    sha256 arm64_golden_gate: "00a93017a098ce1318194d1fbe6966bbf90e8f66395be9cef00aa6ecbdd11083"
    sha256 arm64_tahoe:       "b8de1d4f0d12818b34ba82f699c6a43ada6ccd51cfb373d0f698eb38b4a64e5f"
    sha256 arm64_sequoia:     "ed185cccab70edcb7e30765ed8f98b61d65651604c5cac770138aaeb45ebbed5"
    sha256 arm64_linux:       "33d4004a842166a2e72aa499c3e4d8b508da9acce48d49a3717a2f8567c8b9f7"
    sha256 x86_64_linux:      "53825f15918bbd4163c5f4cadf595357c2894a9e2a9224538abe3155dff8c308"
  end

  on_linux do
    depends_on "zlib-ng-compat"
  end

  def install
    inreplace "src/lib/usefulstuff.c", "ext/standard/php_lcg.h", "ext/random/php_random.h"
    safe_phpize
    system "./configure", "--prefix=#{prefix}", phpconfig, "--enable-xdebug"
    system "make"
    prefix.install "modules/#{extension}.so"
    write_config_file
  end
end
