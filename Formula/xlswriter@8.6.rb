# typed: true
# frozen_string_literal: true

require File.expand_path("../Abstract/abstract-php-extension", __dir__)

# Class for Xlswriter Extension
class XlswriterAT86 < AbstractPhpExtension
  init
  desc "Xlswriter PHP extension"
  homepage "https://github.com/viest/php-ext-xlswriter"
  url "https://pecl.php.net/get/xlswriter-3.0.0.tgz"
  sha256 "a17986ad5ac09529513fc59b2871ca2b53eaec1c2c55cf00be60a292e85ade73"
  revision 3
  head "https://github.com/viest/php-ext-xlswriter.git", branch: "master"
  license "BSD-2-Clause"

  livecheck do
    url "https://pecl.php.net/rest/r/xlswriter/allreleases.xml"
    regex(/<v>(\d+\.\d+\.\d+(?:\.\d+)?)(?=<)/i)
  end

  bottle do
    root_url "https://ghcr.io/v2/shivammathur/extensions"
    manifest_sha256 "b2325c9d3dc080f677e0df8c83b874ded9273f5c6df8e747fef99b00aa31dcb8"
    sha256 cellar: :any_skip_relocation, arm64_golden_gate: "745e319d5d51bf57646153a94f4859628e55906ec5789548ea51a3f6b9a37017"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:       "98ee706051dc5881166d3315426af621d0637c27b43d615c787ce5fedbeb6c2c"
    sha256 cellar: :any_skip_relocation, arm64_sequoia:     "cabb5694b6db1b49f16ac44675505403a27fbf88f492733afab2dced71acc524"
    sha256 cellar: :any,                 arm64_linux:       "b9886ed7e4319fccdee37b83fcd41666970df5b3a7630a4e18842e930c1307c1"
    sha256 cellar: :any,                 x86_64_linux:      "e2a1bc2ee411aba200202f959c465cb87dedea09987c6dacd8b03cf9040bf735"
  end

  def install
    args = %w[
      --with-xlswriter
      --enable-reader
    ]
    ENV.append "CFLAGS", "-std=gnu17"
    Dir.chdir "xlswriter-#{version}"
    inreplace "kernel/common.c", "lxlsx_datetime timestamp_to_datetime", <<~C
      #if PHP_VERSION_ID >= 80600
      static int xlswriter_php_idate(char format, time_t ts, bool localtime)
      {
          int result = 0;
          php_idate(format, ts, localtime, &result);
          return result;
      }
      #define php_idate(format, ts, localtime) xlswriter_php_idate(format, ts, localtime)
      #endif

      lxlsx_datetime timestamp_to_datetime
    C
    safe_phpize
    system "./configure", "--prefix=#{prefix}", phpconfig, *args
    system "make"
    prefix.install "modules/#{extension}.so"
    write_config_file
    add_include_files
  end
end
