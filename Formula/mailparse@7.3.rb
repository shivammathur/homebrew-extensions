# typed: true
# frozen_string_literal: true

require File.expand_path("../Abstract/abstract-php-extension", __dir__)

# Class for Mailparse Extension
class MailparseAT73 < AbstractPhpExtension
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
    manifest_sha256 "4d985a347513d47faf81d39f247278a910c8dda667012475c189c6ff2905f4a1"
    sha256 cellar: :any_skip_relocation, arm64_golden_gate: "b3a873b94d8eee2a14466f99a9041275f3f329bc52e3784092d6b718d936c4a5"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:       "4962ec4a175fd5916032522a141f5103a7adc2278dc98de4210956eac1232a93"
    sha256 cellar: :any_skip_relocation, arm64_sequoia:     "827d2ddd1604dc6b2033cedcff35e3d002a81325c3965275d1cb20a1d031c23a"
    sha256 cellar: :any,                 arm64_linux:       "5bca1d91050bcf825032359d346114e1f44f19a45658d8f8821683a4ef95235a"
    sha256 cellar: :any,                 x86_64_linux:      "818e6d59fec6b8ec84fbe5c34fa9738976ce7760c740bf6accc042c17de9cfb8"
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
