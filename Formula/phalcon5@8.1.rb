# typed: true
# frozen_string_literal: true

require File.expand_path("../Abstract/abstract-php-extension", __dir__)

# Class for Phalcon5 Extension
class Phalcon5AT81 < AbstractPhpExtension
  init
  desc "Phalcon5 PHP extension"
  homepage "https://github.com/phalcon/cphalcon"
  url "https://pecl.php.net/get/phalcon-5.25.0.tgz"
  sha256 "b0e84dcd41b7d9647bbce7af1a5467aab8d73d02da4b4ef6c703320dac0b213b"
  revision 1
  head "https://github.com/phalcon/cphalcon.git", branch: "master"
  license "BSD-3-Clause"

  livecheck do
    url "https://pecl.php.net/rest/r/phalcon/allreleases.xml"
    regex(/<v>(\d+\.\d+\.\d+(?:\.\d+)?)(?=<)/i)
  end

  bottle do
    root_url "https://ghcr.io/v2/shivammathur/extensions"
    manifest_sha256 "5d102d668d1df87d8c2927034e634dbd5a2be68a28919abee68599cc76add011"
    sha256 cellar: :any_skip_relocation, arm64_golden_gate: "e27a88afeca966b55afcab25d7ed13eeb18b5bf96fd204dbe86368a4276c876d"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:       "3b0ec72299dfba09c4066a4462d5d6663a2dca5f9a894fdffffac95c920e689a"
    sha256 cellar: :any_skip_relocation, arm64_sequoia:     "5bcee8e1bad989021393fcba9e8817a5aa31a1052ded7e0bb6a40a8e2f4cded1"
    sha256 cellar: :any,                 arm64_linux:       "e2dde4356454099a0e5cd59ed510163c270282d72f26edc2cf1e01242201f119"
    sha256 cellar: :any,                 x86_64_linux:      "2649625b6534d4076c115ef6d5a930fcefa4b50750a886240b3442426b209112"
  end

  depends_on "pcre"

  def install
    Dir.chdir "phalcon-#{version}"
    safe_phpize
    system "./configure", "--prefix=#{prefix}", phpconfig, "--enable-phalcon"
    system "make"
    prefix.install "modules/#{extension}.so"
    write_config_file
    add_include_files
  end
end
