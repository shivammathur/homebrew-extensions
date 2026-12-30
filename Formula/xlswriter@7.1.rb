# typed: true
# frozen_string_literal: true

require File.expand_path("../Abstract/abstract-php-extension", __dir__)

# Class for Xlswriter Extension
class XlswriterAT71 < AbstractPhpExtension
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
    manifest_sha256 "560d3fcf02289d43aa249e1c5c2375974de3e99777d465923f98fcf9c6976303"
    sha256 cellar: :any_skip_relocation, arm64_golden_gate: "bd0a48918686da8f7af8ff7062ec8d8e5ad9be57d3d1610c0d8e09403603a30d"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:       "5b2df7f25ef53a5f4b85fb7ca649a5a95cbe1451188d99e656d6650e000ed176"
    sha256 cellar: :any_skip_relocation, arm64_sequoia:     "f641ea0fcb2bfb35feeb9ebabc63697c9766231a9e494a69c19ebda2bc5a39ea"
    sha256 cellar: :any,                 arm64_linux:       "f7f6ce74515c84a3b7504f8d0162f972f6cbbe88dd5a8e90346f127a5dab58dc"
    sha256 cellar: :any,                 x86_64_linux:      "4c57811e563694e862e02dd73ed8e0218ee6e46ca067170e6bef4276947fb55c"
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
