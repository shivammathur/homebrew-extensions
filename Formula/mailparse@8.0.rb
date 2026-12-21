# typed: true
# frozen_string_literal: true

require File.expand_path("../Abstract/abstract-php-extension", __dir__)

# Class for Mailparse Extension
class MailparseAT80 < AbstractPhpExtension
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
    manifest_sha256 "65b4af87edadaaa53bc453291caad1d0dc38619edc71ec9b2c788853a12d3b14"
    sha256 cellar: :any_skip_relocation, arm64_golden_gate: "e1a94560691066f6a5dbc5e8e487b813a0491d66240d52f4459a365215f9a9b9"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:       "240f1fed02efcaace2d3043e7e8e7e65bcc8115cec7909f739f7d9211da6265e"
    sha256 cellar: :any_skip_relocation, arm64_sequoia:     "1f7b077a093d66bee1a3f5e6aa91821c2be652c9e5a8cf2b4490a80ba3840336"
    sha256 cellar: :any,                 arm64_linux:       "004b8db5918859cd68f4edac72f9c4286e7cc32953107a109d37d3761c51e514"
    sha256 cellar: :any,                 x86_64_linux:      "3454cb5c4bb0b3a2fd2d45f1570366dd99ac1c42ff655ba4a4082f92ff95b091"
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
