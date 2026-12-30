# typed: true
# frozen_string_literal: true

require File.expand_path("../Abstract/abstract-php-extension", __dir__)

# Class for Xdebug Extension
class XdebugAT56 < AbstractPhpExtension
  init
  desc "Xdebug PHP extension"
  homepage "https://github.com/xdebug/xdebug"
  url "https://pecl.php.net/get/xdebug-2.5.5.tgz"
  sha256 "72108bf2bc514ee7198e10466a0fedcac3df9bbc5bd26ce2ec2dafab990bf1a4"
  revision 1
  head "https://github.com/xdebug/xdebug.git", branch: "master"
  license "PHP-3.0"

  bottle do
    root_url "https://ghcr.io/v2/shivammathur/extensions"
    manifest_sha256 "619b80b4730681c5c02a89a9ebd0f7a2d344f5e8a853638f52c4a2b90cd47bd1"
    sha256 cellar: :any_skip_relocation, arm64_golden_gate: "46c7a364a5f7de3cdf3a4fe3bd8d46671c71f7e62190cc33952c2b1364d9fc21"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:       "bd65521ea2a7ce69b018a4531dd65424a291dd0c6d56ffc02cfdbac0936ef437"
    sha256 cellar: :any_skip_relocation, arm64_sequoia:     "57a73f1a628819044ad6c57ab472fd728df6e771943f4a4c77b90feb4f76e3e9"
    sha256 cellar: :any,                 arm64_linux:       "aaa589c6d4bd42ff79471bc21c39d0ff7577b9b9781a9a9071509b9041f29d08"
    sha256 cellar: :any,                 x86_64_linux:      "a2cadcfea4b7ca293544b05c78fff1339293eea66e7c7f0d1241d0cb61354675"
  end

  conflicts_with "uopz@5.6", because: "uopz for PHP 5.6 conflicts with Xdebug."

  def install
    Dir.chdir "xdebug-#{version}"
    safe_phpize
    system "./configure", "--prefix=#{prefix}", phpconfig, "--enable-xdebug"
    system "make"
    prefix.install "modules/#{extension}.so"
    write_config_file
  end
end
