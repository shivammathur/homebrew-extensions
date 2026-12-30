# typed: true
# frozen_string_literal: true

require File.expand_path("../Abstract/abstract-php-extension", __dir__)

# Class for Xdebug Extension
class XdebugAT70 < AbstractPhpExtension
  init
  desc "Xdebug PHP extension"
  homepage "https://github.com/xdebug/xdebug"
  url "https://github.com/xdebug/xdebug/archive/2.9.0.tar.gz"
  sha256 "d388ad2564a94c52b19eab26983c3686fae8670e13001b51d2cc3b8a1ac4b733"
  revision 1
  head "https://github.com/xdebug/xdebug.git", branch: "master"
  license "PHP-3.0"

  bottle do
    root_url "https://ghcr.io/v2/shivammathur/extensions"
    manifest_sha256 "7c4f6752c39946d220ad8dbcc013440f2efe5dbfba83a13f5e029d922abf408f"
    sha256 cellar: :any_skip_relocation, arm64_golden_gate: "25cc2bdc1a0e10cf11cc352e9a3b4c43a01fe49fb20160201ae2637cefe2d070"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:       "51f6fa1c5d9674b97f5b9020e8fcc90ee45882061edccac8bfdf39236c00a41c"
    sha256 cellar: :any_skip_relocation, arm64_sequoia:     "872dfb84bf796ccc76b8c97d7adb5abc0a86a7448db5c4ad9368f709e011b785"
    sha256 cellar: :any,                 arm64_linux:       "9a8cc9782cc494582da80613430f3c37d1e97c99fb2257a527d0b178c366b0e7"
    sha256 cellar: :any,                 x86_64_linux:      "5f6f766ac68483420c6b05a07f46d51549c360e32a03bf8e4500cbfeda9ef437"
  end

  def install
    safe_phpize
    system "./configure", "--prefix=#{prefix}", phpconfig, "--enable-xdebug"
    system "make"
    prefix.install "modules/#{extension}.so"
    write_config_file
  end
end
