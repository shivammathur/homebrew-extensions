# typed: true
# frozen_string_literal: true

require File.expand_path("../Abstract/abstract-php-extension", __dir__)

# Class for Xdebug Extension
class XdebugAT83 < AbstractPhpExtension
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
    manifest_sha256 "784a3484c9a9ba89247deadabc187e23e049bae31c274aa1cf1c91553499ff5d"
    sha256 arm64_golden_gate: "63f6ad7ea180624a038f182baf910d1c7358bf9f22834980de845232c8f27788"
    sha256 arm64_tahoe:       "bcc8fd560f12819395f719303424aaead28b4e4192100902a48c5bee8c210424"
    sha256 arm64_sequoia:     "16eae5a4dcf5fa012f8ae1e4f686429752bd809020a675aa7d2c0cff616fa563"
    sha256 arm64_linux:       "dfc0f1f0c86197cc8d7d54538e656fc552ccce8d4c4511db5fe9ae81fb23ebbb"
    sha256 x86_64_linux:      "78f8bc92aa52bbb58e0b90b4afe86e620454fe1d5454c9b09bfb2ce8ecf0407a"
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
