# typed: true
# frozen_string_literal: true

require File.expand_path("../Abstract/abstract-php-extension", __dir__)

# Class for Mailparse Extension
class MailparseAT84 < AbstractPhpExtension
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
    manifest_sha256 "f2aee1d92b75305b796ebc9d4ab21d488b0d033411104919c76b8892958a1495"
    sha256 cellar: :any_skip_relocation, arm64_golden_gate: "6885249682139f53b689533277ceb75edcea8c7e295f689f73cb3f9a93140694"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:       "026bfe5048bbf0b4ebb89f7d38462adbda05f504ba7ead9e4f40002442fcdaa7"
    sha256 cellar: :any_skip_relocation, arm64_sequoia:     "79bb69c3df19595b518d6cce207ffbfc1b82d90b896ac4bc26474a750493c35f"
    sha256 cellar: :any,                 arm64_linux:       "127ca63af36b1634948ffe6c50b2eb97787d981711458e899e5a3e8d2510c1bd"
    sha256 cellar: :any,                 x86_64_linux:      "5d4017e9ace08054fa882e06e2b10f4e8a326b658181e004aae8a72c06e6c081"
  end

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
