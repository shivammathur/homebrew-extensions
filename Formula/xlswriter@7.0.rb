# typed: true
# frozen_string_literal: true

require File.expand_path("../Abstract/abstract-php-extension", __dir__)

# Class for Xlswriter Extension
class XlswriterAT70 < AbstractPhpExtension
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
    manifest_sha256 "8af622db878f130c72c768f733b4a14b928345a5f8eb02ad60641fd534da7aab"
    sha256 cellar: :any_skip_relocation, arm64_golden_gate: "b3f69b5d21b6ddef555b1352c1c57565c731ac0ef0993a8a90d6375d2171c02a"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:       "74136a5c0bc228b4947c6fd5193cdb1593d0b0517fcd7d0135faab59a44732d9"
    sha256 cellar: :any_skip_relocation, arm64_sequoia:     "6c15caf42594da42b2324a2d50da1b1bf6cdd3a29b12341443beef2e2e52e29a"
    sha256 cellar: :any,                 arm64_linux:       "ce0a86afc75ae8ea142736c943e93c2c71a622983fc7cd3ce1d9d0de413940ce"
    sha256 cellar: :any,                 x86_64_linux:      "7d141b3cea8f39bd97e77e3c03a09496afeb528f1f2cc60eae819b0cef8cc103"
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
