# typed: true
# frozen_string_literal: true

require File.expand_path("../Abstract/abstract-php-extension", __dir__)

# Class for Mailparse Extension
class MailparseAT73 < AbstractPhpExtension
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
    manifest_sha256 "793ac730e1300b357b45d088c888df51f278a8881172f8b40202f686f5f22f90"
    sha256 cellar: :any_skip_relocation, arm64_golden_gate: "eae97023f3749db01cfe39286e4bae1ea29ff4515c44136041b60ec490a3b428"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:       "e15e693b6c2d678b53f650317e8f3d603a5982fedeb5540d28da6db5409d66c3"
    sha256 cellar: :any_skip_relocation, arm64_sequoia:     "4dfd86b8756a7ea324a5462e99cfa66a9e476c146d85245de466f7a9fb312d1e"
    sha256 cellar: :any,                 arm64_linux:       "547bc0baf10c3cf3958656e46a9bf796f729a0326ea5edf51f1a49f5cbabf91f"
    sha256 cellar: :any,                 x86_64_linux:      "ed52be4954cd87f3602e09202f84508373d87467caa6c0a507ad74c1bfac86a0"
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
