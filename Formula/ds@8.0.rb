# typed: true
# frozen_string_literal: true

require File.expand_path("../Abstract/abstract-php-extension", __dir__)

# Class for Ds Extension
class DsAT80 < AbstractPhpExtension
  init
  desc "Ds PHP extension"
  homepage "https://github.com/php-ds/ext-ds"
  url "https://pecl.php.net/get/ds-1.6.0.tgz"
  sha256 "7c5eaa693e49f43962fa8afa863c51000dc620048dcf9442453c27ca151e291e"
  revision 1
  head "https://github.com/php-ds/ext-ds.git", branch: "master"
  license "MIT"

  bottle do
    root_url "https://ghcr.io/v2/shivammathur/extensions"
    manifest_sha256 "fef2f3b139a4fa13d6521644ec6d9863ffdf9451fa08567faab7fae04126783e"
    sha256 cellar: :any_skip_relocation, arm64_golden_gate: "2c9bb69995d1442977e5f01dda3fe9f09294c8ad6c02aad9220dacafffe0b716"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:       "3eac7e4a7baaef85d3a73fa6a6aea2fcf46bb92d69591369850c7247913006fa"
    sha256 cellar: :any_skip_relocation, arm64_sequoia:     "0e20e076703416c300ef00fdda5fc286627d42441944e2ba5b09b44a56968304"
    sha256 cellar: :any,                 arm64_linux:       "f86cf30297f1fba2358b0c2150556c1a470f0a58450318bec8125e978388b810"
    sha256 cellar: :any,                 x86_64_linux:      "c8712e59296862f73e511ea18efa0a6c252578b85717d350077ed86fea65f25b"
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
