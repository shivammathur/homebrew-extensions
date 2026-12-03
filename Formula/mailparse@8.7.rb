# typed: true
# frozen_string_literal: true

require File.expand_path("../Abstract/abstract-php-extension", __dir__)

# Class for Mailparse Extension
class MailparseAT87 < AbstractPhpExtension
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
    manifest_sha256 "d034a919a76718681513976ff58450929efb733161fd9583abcf39adebf3f458"
    sha256 cellar: :any_skip_relocation, arm64_golden_gate: "d723578f254b9ffe12b128b3a0d5df1e9853c2a95387e227fedc1b5f049c67d1"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:       "264ad0baec3f17946e541cd82c2a747bcc8fe75e4d9772a374a021df8542dd8e"
    sha256 cellar: :any_skip_relocation, arm64_sequoia:     "bf660026cd6ba539ee595503f2c64e2a2a687c31cf854423b8bdcf5cb4631d87"
    sha256 cellar: :any,                 arm64_linux:       "75045be40014c13dfbd37e8f06c86c186013bf0aa86bf2f7925388956c2975eb"
    sha256 cellar: :any,                 x86_64_linux:      "bf96549f20461113e5016e90d3dfb13bf4d5981e0f903baf47e4a6f61fd3867a"
  end

  depends_on "re2c" => :build

  def install
    # Work around configure issues with Xcode 16
    ENV.append "CFLAGS", "-Wno-implicit-function-declaration"

    Dir.chdir "mailparse-#{version}"
    safe_phpize
    system "./configure", "--prefix=#{prefix}", phpconfig, "--enable-mailparse"
    system "make"
    prefix.install "modules/#{extension}.so"
    write_config_file
    add_include_files
  end
end
