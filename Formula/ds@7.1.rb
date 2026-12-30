# typed: true
# frozen_string_literal: true

require File.expand_path("../Abstract/abstract-php-extension", __dir__)

# Class for Ds Extension
class DsAT71 < AbstractPhpExtension
  init
  desc "Ds PHP extension"
  homepage "https://github.com/php-ds/ext-ds"
  url "https://pecl.php.net/get/ds-1.3.0.tgz"
  sha256 "0114b146e1036d75a83cd438200df73db030b5d12b8c687843809d1d0cec91be"
  revision 1
  head "https://github.com/php-ds/ext-ds.git", branch: "master"
  license "MIT"

  bottle do
    root_url "https://ghcr.io/v2/shivammathur/extensions"
    manifest_sha256 "882ccd585c6de9f5d27d4a8ed9c696cbfc276a869d27614289c9744c07a6efaf"
    sha256 cellar: :any_skip_relocation, arm64_golden_gate: "c7bf2b3c2e4078c0216a1f743a531e1fd80057fc37c61a7c400c790c0cf205a9"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:       "bed9c1f1443a5faf533e11c033835bd6456860e0a77fd844ac276b99e11e5956"
    sha256 cellar: :any_skip_relocation, arm64_sequoia:     "d116bed86e2ab16c45a31fb45da5ddfb2c91529a737ffbb617879c381f742d09"
    sha256 cellar: :any,                 arm64_linux:       "e0b2c8393a463e3f75c26d711ea1b4e86f34aacabf66b829acdd80277e7a76a3"
    sha256 cellar: :any,                 x86_64_linux:      "d74233b2eb3b7cb59c00668149063d972483680f649c4c81f4effb8114a15108"
  end

  def install
    Dir.chdir "ds-#{version}"
    safe_phpize
    system "./configure", "--prefix=#{prefix}", phpconfig, "--enable-ds"
    system "make"
    prefix.install "modules/#{extension}.so"
    write_config_file
    add_include_files
  end
end
