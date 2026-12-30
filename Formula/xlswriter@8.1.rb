# typed: true
# frozen_string_literal: true

require File.expand_path("../Abstract/abstract-php-extension", __dir__)

# Class for Xlswriter Extension
class XlswriterAT81 < AbstractPhpExtension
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
    manifest_sha256 "b967ecb0c6d6be9eca9e1283df0c4c79bc856c9ffe638d798da7fd2a809a2581"
    sha256 cellar: :any_skip_relocation, arm64_golden_gate: "b41d48fddf5410d81d597aa948123b0833071d28cf1ca17b70cfaf78d2b03436"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:       "3c8e0012fff1a1de440d2b6723bfd077ce50794a7b760083560fdec59dc0dcc8"
    sha256 cellar: :any_skip_relocation, arm64_sequoia:     "8af2ce81698d7c91f3720363d9251c1aeb37914376eee0c2978d71a4da2be5cf"
    sha256 cellar: :any,                 arm64_linux:       "725eaf9cdbe6f5092c195a8f7ef8bee5b9cb78683f11be27f394ad3b677f50d6"
    sha256 cellar: :any,                 x86_64_linux:      "6ce35a1bd6008972f9fd1d4d052ffd114ac939edef0e3712dbea16d9689e4a33"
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
