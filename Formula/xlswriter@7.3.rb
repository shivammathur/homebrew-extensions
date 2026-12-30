# typed: true
# frozen_string_literal: true

require File.expand_path("../Abstract/abstract-php-extension", __dir__)

# Class for Xlswriter Extension
class XlswriterAT73 < AbstractPhpExtension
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
    manifest_sha256 "94f8928f2b4b6412771c46366a460545cab6088a19a3d85297b811ae5f3f1a5b"
    sha256 cellar: :any_skip_relocation, arm64_golden_gate: "3baa8078fa008ec79feb33e94a856cbc85d87145797a26db1bc6c6f8eaa6ded4"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:       "9b96dea4c3b989bf8f6c14f3b1de1a0ed3bf71e6fc4892e2ad8980f3e7e5a085"
    sha256 cellar: :any_skip_relocation, arm64_sequoia:     "95741623459b1212838f8314030320829edf3b962580c285ac4255d59f1a1b37"
    sha256 cellar: :any,                 arm64_linux:       "dbe1de6cd642829b13a489bd5eeacdb4af3aad7becd26ebf5ae9661dae47c4b0"
    sha256 cellar: :any,                 x86_64_linux:      "33caf1dc4d591d5b5353667a791a20663b1ea28c98014e1665df12fb25b880d1"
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
