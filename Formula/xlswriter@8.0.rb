# typed: true
# frozen_string_literal: true

require File.expand_path("../Abstract/abstract-php-extension", __dir__)

# Class for Xlswriter Extension
class XlswriterAT80 < AbstractPhpExtension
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
    manifest_sha256 "a9760b3395422ae15b3228aa6870600e7f02cf1a4fd0a853b991e975d0c03dd7"
    sha256 cellar: :any_skip_relocation, arm64_golden_gate: "eb6fb4c86439c97223368cfc1a9bcccda9859234397986146271ebd690b4dec5"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:       "df153bd6a15d9753ed1c8844e947f5797a67ef881b39755d9f69295d08cfedd0"
    sha256 cellar: :any_skip_relocation, arm64_sequoia:     "c33f8545df558df5fcc26a962ef4e205623e399362a7b7bafccb4c79b41bd719"
    sha256 cellar: :any,                 arm64_linux:       "d4ddfb663d852442e116e22ea213450d8b19c6d4adcc990bcdb911d0be584013"
    sha256 cellar: :any,                 x86_64_linux:      "20a7a9ad37180acf94e535cef8ab7f7e3966f50a9f76b31f4442a13729d19bd4"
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
