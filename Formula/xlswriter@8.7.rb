# typed: true
# frozen_string_literal: true

require File.expand_path("../Abstract/abstract-php-extension", __dir__)

# Class for Xlswriter Extension
class XlswriterAT87 < AbstractPhpExtension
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
    manifest_sha256 "041e5a371f8291b6a21c6efe3b5dd9c67aea5462eef2821e0b1f522be02f03af"
    sha256 cellar: :any_skip_relocation, arm64_golden_gate: "8d438cf07cf37e66104356e70981dcd4639b34fb6a95893c8f13d5609d505c89"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:       "d325341c863ad24b33417679469a8165434aa0c9fb99d51be4bbce6c6e1f13e3"
    sha256 cellar: :any_skip_relocation, arm64_sequoia:     "2542708598c991f853b90f1591ff7e9643adb29f88a2b3377b171178f6e6b7e8"
    sha256 cellar: :any,                 arm64_linux:       "8f7f769a442f868fd118bbdce83ff8b385d41e594c859790e3c31102f0075e4a"
    sha256 cellar: :any,                 x86_64_linux:      "7eb1a67b5a295ca565f5146084ff6c4df21d3088d51441a242c2dd2afa37455d"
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
