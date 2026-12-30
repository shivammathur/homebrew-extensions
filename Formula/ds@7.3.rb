# typed: true
# frozen_string_literal: true

require File.expand_path("../Abstract/abstract-php-extension", __dir__)

# Class for Ds Extension
class DsAT73 < AbstractPhpExtension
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
    manifest_sha256 "db0189c387ab2e4538e733af4ded8f850eb2aade105272d0a4a611ebc0deab25"
    sha256 cellar: :any_skip_relocation, arm64_golden_gate: "3bec3b6fc37c6a3b0db7254179103bcfc5b30d6fefee717fe9efe8fed0976a7a"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:       "f48e59de8ddab44dbd6dccc8e472e7c213bf94584c6d2700db153d87669979b8"
    sha256 cellar: :any_skip_relocation, arm64_sequoia:     "ebf6818b94664fa6539d5a248b51962435b5074212bd35221a1f0e5e4bb34a32"
    sha256 cellar: :any,                 arm64_linux:       "aed6dbfa6b735977f8accaf1813f1dca38514e1b83d79da4c0cc51cd434c414e"
    sha256 cellar: :any,                 x86_64_linux:      "609a22c19225e3da6a4e0cf138c7fabe8cfe2130ec09d10ce8e9b82ea2824945"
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
