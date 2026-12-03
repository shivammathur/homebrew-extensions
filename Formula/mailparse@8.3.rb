# typed: true
# frozen_string_literal: true

require File.expand_path("../Abstract/abstract-php-extension", __dir__)

# Class for Mailparse Extension
class MailparseAT83 < AbstractPhpExtension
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
    manifest_sha256 "f4561f6f9b0371aa0ded70b606bb3ef4eacedd6df7a034cf21762f5bcb6b3c85"
    sha256 cellar: :any_skip_relocation, arm64_golden_gate: "fc3d3e3d3e786fb3148f36f52e7b16037a9ee6f90bffad78735fa26dac7052b7"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:       "54a9a267c38d08c673d64ab62bedf2a6769b3ac1450ae284a311808953e6c124"
    sha256 cellar: :any_skip_relocation, arm64_sequoia:     "30dca8c789ac494be844d0524791243f6f4c400c42ee62b6bc78179c17cd6bbd"
    sha256 cellar: :any,                 arm64_linux:       "11babb85153466b916d2b4813bf24ca5f216ca9520200799122c9d8592ac8158"
    sha256 cellar: :any,                 x86_64_linux:      "f5409622b021dba6fc3fd98365e88fc3f017c56ceb9047605bf9088fd872625b"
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
