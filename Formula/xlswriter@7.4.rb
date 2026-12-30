# typed: true
# frozen_string_literal: true

require File.expand_path("../Abstract/abstract-php-extension", __dir__)

# Class for Xlswriter Extension
class XlswriterAT74 < AbstractPhpExtension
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
    manifest_sha256 "d316898e012f1705bd2cdcd27996ccf8f08b02065f89a03a42a3d9237a23d3f0"
    sha256 cellar: :any_skip_relocation, arm64_golden_gate: "ef4680deb2e93c0400413a93d20b1e70af410529a4e9466e180b19ace194893f"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:       "2be966b20c365f84c729b88bfbe2a6976a63fdb80eafb3449470f94089439e7f"
    sha256 cellar: :any_skip_relocation, arm64_sequoia:     "3e24420a6e3b40b0b983a0d53ee88aa20fa76249fbf4a50128d3f0c4c05300bc"
    sha256 cellar: :any,                 arm64_linux:       "15d919d8a9778250585279739079370e1f8c8094eac5f786bf9c781c3e3d2b40"
    sha256 cellar: :any,                 x86_64_linux:      "d4739b4e2f0d0cfb32f76eecca6ac16248fb615027731e323f152ac397098fff"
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
