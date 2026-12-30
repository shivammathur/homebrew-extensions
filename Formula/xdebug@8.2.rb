# typed: true
# frozen_string_literal: true

require File.expand_path("../Abstract/abstract-php-extension", __dir__)

# Class for Xdebug Extension
class XdebugAT82 < AbstractPhpExtension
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
    manifest_sha256 "a2cb7ed9e1cc963ca85008bc09de613e6f0de57f209f8070914ba3528d22797b"
    sha256 arm64_golden_gate: "b6267bdbf93e62cae87e785893bb0781fc17b99b5e6583d64d11e1da089edc0f"
    sha256 arm64_tahoe:       "09fb7175d8bac164ac251a97c0727e1bc799210bf38f48335df35bec72d573f0"
    sha256 arm64_sequoia:     "2cd3ad9c050b7d3d491d4bc4d655c9ae7bc7b62bfddc6527aa694f7ba7d426f8"
    sha256 arm64_linux:       "54b7a1be832132c7dce5db3cfea3dab46160be474862eac656217ea1f0e5a214"
    sha256 x86_64_linux:      "dfa7287689bdf00ea17665c8a5186940eedd018c54ab124201491b183a6aef0c"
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
