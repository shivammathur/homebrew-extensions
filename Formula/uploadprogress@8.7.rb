# typed: true
# frozen_string_literal: true

require File.expand_path("../Abstract/abstract-php-extension", __dir__)

# Class for Uploadprogress Extension
class UploadprogressAT87 < AbstractPhpExtension
  init
  desc "Uploadprogress PHP extension"
  homepage "https://github.com/php/pecl-php-uploadprogress"
  url "https://pecl.php.net/get/uploadprogress-2.0.2.tgz"
  sha256 "2c63ce727340121044365f0fd83babd60dfa785fa5979fae2520b25dad814226"
  revision 3
  head "https://github.com/php/pecl-php-uploadprogress.git", branch: "master"
  license "PHP-3.01"

  livecheck do
    url "https://pecl.php.net/rest/r/uploadprogress/allreleases.xml"
    regex(/<v>(\d+\.\d+\.\d+(?:\.\d+)?)(?=<)/i)
  end

  bottle do
    root_url "https://ghcr.io/v2/shivammathur/extensions"
    manifest_sha256 "a2b293a113a3e1c8724d6c2a7bbd51b842edf21079a4e94d75c0ba4b5a8e5864"
    sha256 cellar: :any_skip_relocation, arm64_golden_gate: "a3e1256d77d499b368ec424f3ce314b7fa059d6c5120e8c93939453af202a4aa"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:       "acadc51243fba7f3b60676a438a4f93bc8d198f87368ebfe7637af040aac6a80"
    sha256 cellar: :any_skip_relocation, arm64_sequoia:     "f056c4bb1f99fd1115c8bb1e9df2a9e6152237963075f8a2bae7e663e3b90e3d"
    sha256 cellar: :any,                 arm64_linux:       "ccfdb2b964373ff12b2081c019a7b949aab52f1e11a1b7ab18ca6c2fb4288b3b"
    sha256 cellar: :any,                 x86_64_linux:      "b82d0c1b3e901d6209e7408177653447dae6a9971a879bd4e915391c0b299914"
  end

  def install
    Dir.chdir "uploadprogress-#{version}"
    inreplace "uploadprogress.c", "INI_BOOL(", "zend_ini_bool_literal("
    inreplace "uploadprogress.c", "INI_STR(", "zend_ini_string_literal("
    safe_phpize
    system "./configure", "--prefix=#{prefix}", phpconfig, "--enable-uploadprogress"
    system "make"
    prefix.install "modules/#{extension}.so"
    write_config_file
    add_include_files
  end
end
