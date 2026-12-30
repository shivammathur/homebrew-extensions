# typed: true
# frozen_string_literal: true

require File.expand_path("../Abstract/abstract-php-extension", __dir__)

# Class for Phalcon5 Extension
class Phalcon5AT84 < AbstractPhpExtension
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
    manifest_sha256 "c737d128e064d1938bbead4e4c608d241f264572118b11879c6f80327454e434"
    sha256 cellar: :any_skip_relocation, arm64_golden_gate: "1dfd0feea21fdfe91e2c1fd1e01b037f781fc37fb3746cf195fe3ad3bf15bc95"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:       "c84c3bfec1b8131b3c83f92dfaa0319555a00cbf07c1d4a34d27fa6ea347142c"
    sha256 cellar: :any_skip_relocation, arm64_sequoia:     "a364cff9302bfc72674ac455eb714f898d301fa4a9a181a2f3d206c1b78d2470"
    sha256 cellar: :any,                 arm64_linux:       "1f8a7daa90a505e1d6c8841822f3f0564bae7b94f09f6350a97b759dcd0978a6"
    sha256 cellar: :any,                 x86_64_linux:      "81342e8ce1fff2795c53fe31f5507372541d84575602e5a8377bf3c9f8d3cd9c"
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
