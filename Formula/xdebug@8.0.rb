# typed: true
# frozen_string_literal: true

require File.expand_path("../Abstract/abstract-php-extension", __dir__)

# Class for Xdebug Extension
class XdebugAT80 < AbstractPhpExtension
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
    manifest_sha256 "688f66eef75ba6dd8bc67cfee544a8285c81e5d56bdf43b5d7cc664ef67fecc7"
    sha256 arm64_golden_gate: "901a774dfe38507540e77cdfe70a9420eae81a55bd9216f9bfe54db04598170b"
    sha256 arm64_tahoe:       "3ad602c8b20da020138c03477943bbbae6e0f5647544da599a94a9d798a6687d"
    sha256 arm64_sequoia:     "00ac87c7b26abe84aa7a2ec3f1513faf11186594b7785ea07ffdbb15d1fc701b"
    sha256 arm64_linux:       "c278f9d93068d1af562b3a4e8a5172e2f657ba8461ba8af0b4abc122801061b4"
    sha256 x86_64_linux:      "b8085cf001568b94a3a1585dae78906d53e37c9f8baee176f5d6521c663493bd"
  end

  on_linux do
    depends_on "zlib-ng-compat"
  end

  def install
    safe_phpize
    system "./configure", "--prefix=#{prefix}", phpconfig, "--enable-xdebug"
    system "make"
    prefix.install "modules/#{extension}.so"
    write_config_file
  end
end
