# typed: true
# frozen_string_literal: true

require File.expand_path("../Abstract/abstract-php-extension", __dir__)

# Class for Mailparse Extension
class MailparseAT80 < AbstractPhpExtension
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
    manifest_sha256 "59a1cd3519efff49f533729bd128e84f2058ed8893c2dba68b3121007f759394"
    sha256 cellar: :any_skip_relocation, arm64_golden_gate: "648b23c29a5d357facd3e5d88d76c76582ab0f5f9dbda1420971b78fbe8d9132"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:       "3f2d05d182fd87cdae642a34b154855f0671452bcb84e40adcf3160feb3c9689"
    sha256 cellar: :any_skip_relocation, arm64_sequoia:     "4035057a7be4035bc11f239d14befeb4e5bf3e61e35adb8f49c4ecaf03079d7c"
    sha256 cellar: :any,                 arm64_linux:       "a4e1e3c918393d4b76fe7003857d3f4257f8ea7978f0831b2e7db9b9e4cd35a6"
    sha256 cellar: :any,                 x86_64_linux:      "6831a606b2da52cff87012635f5cb258d51eeb8fb3ce8aa699558a50cfbaf714"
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
