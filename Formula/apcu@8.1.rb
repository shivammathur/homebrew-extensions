# typed: true
# frozen_string_literal: true

require File.expand_path("../Abstract/abstract-php-extension", __dir__)

# Class for Apcu Extension
class ApcuAT81 < AbstractPhpExtension
  init
  desc "Apcu PHP extension"
  homepage "https://github.com/krakjoe/apcu"
  url "https://pecl.php.net/get/apcu-5.2.0.tgz"
  sha256 "3ee4330c8405c30f2befa8af0824d634cd8a08abf0393f999a56d2e44069281b"
  head "https://github.com/krakjoe/apcu.git", branch: "master"
  license "PHP-3.01"

  livecheck do
    url "https://pecl.php.net/rest/r/apcu/allreleases.xml"
    regex(/<v>(\d+\.\d+\.\d+(?:\.\d+)?)(?=<)/i)
  end

  bottle do
    root_url "https://ghcr.io/v2/shivammathur/extensions"
    manifest_sha256 "dc6ea7e9709d8d480bf358e6956a2df1df7ded13d7cb32cb3c7306247968c51f"
    sha256 cellar: :any_skip_relocation, arm64_golden_gate: "2a1fe9a0f2cd7c49dfd1f8b75262daebae807deb997d771f713e1fde28f07e3b"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:       "7c3f664b245f46fabdddaf966e0209a2b2edd6f1e24fa25f0886739722b01ebf"
    sha256 cellar: :any_skip_relocation, arm64_sequoia:     "76c61d923a579781f55cdcd32c6558f65ad38960059e0d063b7ebb050ee1cf8a"
    sha256 cellar: :any,                 arm64_linux:       "faea15a74cae898943174f2cd9a6f5baea71b84c03db1a3f3530ca6b4080deab"
    sha256 cellar: :any,                 x86_64_linux:      "c1661f543b3ba02f711d7094a6871f715a412d8faef676ee86e6520aba3cc369"
  end

  def install
    Dir.chdir "apcu-#{version}"
    safe_phpize
    system "./configure", "--prefix=#{prefix}", phpconfig, "--enable-apcu"
    system "make"
    prefix.install "modules/#{extension}.so"
    write_config_file
    add_include_files
  end
end
