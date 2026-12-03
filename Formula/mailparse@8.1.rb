# typed: true
# frozen_string_literal: true

require File.expand_path("../Abstract/abstract-php-extension", __dir__)

# Class for Mailparse Extension
class MailparseAT81 < AbstractPhpExtension
  init
  desc "Mailparse PHP extension"
  homepage "https://github.com/php/pecl-mail-mailparse"
  url "https://pecl.php.net/get/mailparse-3.2.2.tgz"
  sha256 "3d7219423e72e01bc525b2b3307724ebf5820aba642a122cbd4876f50c1db073"
  head "https://github.com/php/pecl-mail-mailparse.git", branch: "master"
  license "PHP-3.01"

  livecheck do
    url "https://pecl.php.net/rest/r/mailparse/allreleases.xml"
    regex(/<v>(\d+\.\d+\.\d+(?:\.\d+)?)(?=<)/i)
  end

  bottle do
    root_url "https://ghcr.io/v2/shivammathur/extensions"
    manifest_sha256 "c644af5a7bfb56ef1d1867fb6b3152cb8ebd1730e84cbb7c193bfc455e29116a"
    sha256 cellar: :any_skip_relocation, arm64_golden_gate: "d68cda2f7767964675d060eacaebdf15af68b73ea7997687b84df1835bd1a798"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:       "17b208bdd0b6fc75ca94a79ffbea1b4045772f0dfd1a849899a53e8282101acf"
    sha256 cellar: :any_skip_relocation, arm64_sequoia:     "278beaa825145f1a626ba495bea2cbc23b43d378598aacee576613e3de882fcb"
    sha256 cellar: :any,                 arm64_linux:       "11f3a6dbba8cf7d4fccc333f4bebcad8805a49d3d39d090ef35c991ceb8f78ae"
    sha256 cellar: :any,                 x86_64_linux:      "eb3a454fef4d5bf439634463ff642c38c9d69babc35e89d00f9899d9b5ddf963"
  end

  def install
    Dir.chdir "mailparse-#{version}"
    safe_phpize
    system "./configure", "--prefix=#{prefix}", phpconfig, "--enable-mailparse"
    system "make"
    prefix.install "modules/#{extension}.so"
    write_config_file
    add_include_files
  end
end
