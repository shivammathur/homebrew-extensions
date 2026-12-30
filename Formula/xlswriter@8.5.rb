# typed: true
# frozen_string_literal: true

require File.expand_path("../Abstract/abstract-php-extension", __dir__)

# Class for Xlswriter Extension
class XlswriterAT85 < AbstractPhpExtension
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
    manifest_sha256 "5eb7956cbb346e01c43a9fba28b267390afb133c5908a3354cd3e05ca5a6f6be"
    sha256 cellar: :any_skip_relocation, arm64_golden_gate: "df1a91bb6e3a2cd50d0f31798e08510698d298ec2888e7f18b48e82075bf7200"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:       "23cb26778b13acb91acabb4f89d7b27eea2a8083ae8942156275494da320e4ef"
    sha256 cellar: :any_skip_relocation, arm64_sequoia:     "1c72ca30799940febd922448354472f4c7d8e0b2ecf6275da25ecd46966694ec"
    sha256 cellar: :any,                 arm64_linux:       "566184f466f221fd82cafcf2db7d8b4f9743b767aa91041aa2464de788c991e3"
    sha256 cellar: :any,                 x86_64_linux:      "87e3758ed28fa3ecab4239fa130a638ee7154d735a6dba078de6934c815e80a7"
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
