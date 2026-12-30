# typed: true
# frozen_string_literal: true

require File.expand_path("../Abstract/abstract-php-extension", __dir__)

# Class for Xdebug Extension
class XdebugAT71 < AbstractPhpExtension
  init
  desc "Xdebug PHP extension"
  homepage "https://github.com/xdebug/xdebug"
  url "https://github.com/xdebug/xdebug/archive/2.9.8.tar.gz"
  sha256 "28f8de8e6491f51ac9f551a221275360458a01c7690c42b23b9a0d2e6429eff4"
  revision 1
  head "https://github.com/xdebug/xdebug.git", branch: "master"
  license "PHP-3.0"

  bottle do
    root_url "https://ghcr.io/v2/shivammathur/extensions"
    manifest_sha256 "771958ad8f796cfe2a26da0dee68cabddb2e66bb86693c21da0c8b4fed8bb939"
    sha256 cellar: :any_skip_relocation, arm64_golden_gate: "7db9f8a10e8492a4bc5062670765c1b37cbbe132a3c16970b07b9a6ce8087e81"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:       "63014b73715f60497ea10bc6823b9c066bac92577e704501c8d36c3832d24c7c"
    sha256 cellar: :any_skip_relocation, arm64_sequoia:     "63f633968df11ca477c92c38f5666cff1c80ae72fc55bbc835d29c6e1467cfaa"
    sha256 cellar: :any,                 arm64_linux:       "98c6e8400c7898170c366b89f7932a6b54298597a96849a6e54f6a42f7a71fa2"
    sha256 cellar: :any,                 x86_64_linux:      "762cce8c213c9e5f02167e24b17a9f9ce11bfaff4480a27dfcccca013863bc18"
  end

  def install
    safe_phpize
    system "./configure", "--prefix=#{prefix}", phpconfig, "--enable-xdebug"
    system "make"
    prefix.install "modules/#{extension}.so"
    write_config_file
  end
end
