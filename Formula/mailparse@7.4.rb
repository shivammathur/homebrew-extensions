# typed: true
# frozen_string_literal: true

require File.expand_path("../Abstract/abstract-php-extension", __dir__)

# Class for Mailparse Extension
class MailparseAT74 < AbstractPhpExtension
  init
  desc "Mailparse PHP extension"
  homepage "https://github.com/php/pecl-mail-mailparse"
  url "https://pecl.php.net/get/mailparse-3.2.3.tgz"
  sha256 "abd4264cea71c6c3cf317f30415760e7648542d440087528105c53c41c09679b"
  head "https://github.com/php/pecl-mail-mailparse.git", branch: "master"
  license "PHP-3.01"

  livecheck do
    url "https://pecl.php.net/rest/r/mailparse/allreleases.xml"
    regex(/<v>(\d+\.\d+\.\d+(?:\.\d+)?)(?=<)/i)
  end

  bottle do
    root_url "https://ghcr.io/v2/shivammathur/extensions"
    manifest_sha256 "7a96d76a4a5a3e65045e297e998d004947a7753668144929df00f9d691016ae9"
    sha256 cellar: :any_skip_relocation, arm64_golden_gate: "97238d762e10acb693a792c9167d6a83bf86ac95ec0c8d94f325177ceb15dcdd"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:       "5b546387af106eff1b779f1e137afc0c745eb9d21bdb645a0e2ad5fc4ea507af"
    sha256 cellar: :any_skip_relocation, arm64_sequoia:     "d9c9d015970eff67664220bfe8b7b8cd0294fdb1452fde53b1dbfebdfbf50091"
    sha256 cellar: :any,                 arm64_linux:       "291bd8c602114a0e90311a54d5d570aa666abdb2f25cf30a714708ab9e0d5345"
    sha256 cellar: :any,                 x86_64_linux:      "e156a398d4d8347dd21ef5288e822793574c6ab650406d08767f7d889191da40"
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
