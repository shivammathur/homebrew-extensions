# typed: true
# frozen_string_literal: true

require File.expand_path("../Abstract/abstract-php-extension", __dir__)

# Class for Xdebug Extension
class XdebugAT85 < AbstractPhpExtension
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
    manifest_sha256 "0839aee10d55d0d068e234f8cc08fbaa54266cccb241fdc8eaf26e4ddb333c80"
    sha256 arm64_golden_gate: "08aad7853af94737dedd2c61e71d1c3c762eb0986b5ebc2c12d6416a158806fa"
    sha256 arm64_tahoe:       "28979d5aca557ce2d2f036121c9dcbff3a14c32c865280d1beac7f21b798d471"
    sha256 arm64_sequoia:     "dd8bd035c33bb8d431d9943f6eb9e907e8eaae24f55ed077bbddbb4323f1b16b"
    sha256 arm64_linux:       "416e3c20a6f5f2f0bbe36d005e327742952f0feb941f1b55f73a6c3660ec006e"
    sha256 x86_64_linux:      "bcc8cbc44c4ca40a843cc78fd069455997b9519ff9a03f738eb0104cf59d98d4"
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
