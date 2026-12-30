# typed: true
# frozen_string_literal: true

require File.expand_path("../Abstract/abstract-php-extension", __dir__)

# Class for Xlswriter Extension
class XlswriterAT83 < AbstractPhpExtension
  init
  desc "Xlswriter PHP extension"
  homepage "https://github.com/viest/php-ext-xlswriter"
  url "https://pecl.php.net/get/xlswriter-3.0.0.tgz"
  sha256 "a17986ad5ac09529513fc59b2871ca2b53eaec1c2c55cf00be60a292e85ade73"
  revision 1
  head "https://github.com/viest/php-ext-xlswriter.git", branch: "master"
  license "BSD-2-Clause"

  livecheck do
    url "https://pecl.php.net/rest/r/xlswriter/allreleases.xml"
    regex(/<v>(\d+\.\d+\.\d+(?:\.\d+)?)(?=<)/i)
  end

  bottle do
    root_url "https://ghcr.io/v2/shivammathur/extensions"
    manifest_sha256 "52d0cded79565dbfd35424469d2116ad75c0f1cd671638ca6d3e5e1d2a1becae"
    sha256 cellar: :any_skip_relocation, arm64_golden_gate: "35cd1bfc616bf36c77362c8d0adb9adf2da627d7e47c71d9ebf736ce77d8bbf8"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:       "0fd7996b12dcfdf4defb8276905f5937cd2b9422c01e392a6588c80aca73c64b"
    sha256 cellar: :any_skip_relocation, arm64_sequoia:     "ccb2a2481baa5fa6159040c7b13821370cb7b6aebc162275952d44ad6809ab5d"
    sha256 cellar: :any,                 arm64_linux:       "8d6e9f379b5e5757574ca5c30024df5d5e7877c761e10b0c79935b58d141396e"
    sha256 cellar: :any,                 x86_64_linux:      "ae01cf15a44b3509ae7e7c337b41e5c4556655593ae5bcad39ed161f36fadae6"
  end

  def install
    args = %w[
      --with-xlswriter
      --enable-reader
    ]
    Dir.chdir "xlswriter-#{version}"
    safe_phpize
    system "./configure", "--prefix=#{prefix}", phpconfig, *args
    system "make"
    prefix.install "modules/#{extension}.so"
    write_config_file
    add_include_files
  end
end
