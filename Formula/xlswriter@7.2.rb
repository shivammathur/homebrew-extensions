# typed: true
# frozen_string_literal: true

require File.expand_path("../Abstract/abstract-php-extension", __dir__)

# Class for Xlswriter Extension
class XlswriterAT72 < AbstractPhpExtension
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
    manifest_sha256 "d1e1277a4325055e75c64160946d91438723405c544db8eeefec2dc417436094"
    sha256 cellar: :any_skip_relocation, arm64_golden_gate: "e88af5baaa39a51deae9a11ce6b45bc4202559b58ce0f234bf9a3053f78ba9c0"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:       "dda1624cf11a35378251d3a4c441e98194524107414666f99332946dcc2ccdd9"
    sha256 cellar: :any_skip_relocation, arm64_sequoia:     "f907ebb279594b975a811e0c8ec6c294f267a25d882bac0d992210a654967bae"
    sha256 cellar: :any,                 arm64_linux:       "a4861aeb59be28910cefc27150bb49145094e734eac60bf247972b6a40fce875"
    sha256 cellar: :any,                 x86_64_linux:      "132ec60c845dbd7e3514e6c54d47bd37cc449842eb4dc02b1743fb80d71b167c"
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
