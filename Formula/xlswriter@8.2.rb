# typed: true
# frozen_string_literal: true

require File.expand_path("../Abstract/abstract-php-extension", __dir__)

# Class for Xlswriter Extension
class XlswriterAT82 < AbstractPhpExtension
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
    manifest_sha256 "c5890124cef755f2771dbc2441e52063ed767c79d963380fc08e5755e19e14e2"
    sha256 cellar: :any_skip_relocation, arm64_golden_gate: "03d7687cdb0e8c46b5fdd28dd56bc3a37b43890051f8c5d1bc031ed85b4adb18"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:       "2c69706dcff255564ee170de4547cc991950408b50aefe96e354c7f5e4f9c5ba"
    sha256 cellar: :any_skip_relocation, arm64_sequoia:     "93171b02d9f60dae03e0711a7dfd5ad60bcea535fb341a576722167c6b556172"
    sha256 cellar: :any,                 arm64_linux:       "c08675fb7c7508cc51b0ed60d332973c4f5cf6976c0403ff754b5649a65e9b09"
    sha256 cellar: :any,                 x86_64_linux:      "32b3e7e33c18e1ab840592f808e55d16498f19560bb9d3413950fa3dc3d10c27"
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
