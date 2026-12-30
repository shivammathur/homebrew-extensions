# typed: true
# frozen_string_literal: true

require File.expand_path("../Abstract/abstract-php-extension", __dir__)

# Class for Xlswriter Extension
class XlswriterAT84 < AbstractPhpExtension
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
    manifest_sha256 "7df5f4d23ee57769c0819c32f9f26e5596162547028ae4d34a6952644dd60a59"
    sha256 cellar: :any_skip_relocation, arm64_golden_gate: "189908228d6487b29ee30da5cec859c7f38f46c5c98ce72d7e893c5b35671465"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:       "aa34e1cb03e308040712e60fd2a682e72149442622d935802f8e2a9f78455e00"
    sha256 cellar: :any_skip_relocation, arm64_sequoia:     "192a7a4105d00399f775930e9cca5be62b10e2911e1d9f7536011de49c3dd22f"
    sha256 cellar: :any,                 arm64_linux:       "bb5affa6cf76533080d0add627e7da63b3677c749787cc3e96219c68dc0f3d3f"
    sha256 cellar: :any,                 x86_64_linux:      "461497493121b7198fdfd43dff690c5b7584c3a8f7a400fb01576ede5206d9a8"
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
