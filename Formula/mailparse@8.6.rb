# typed: true
# frozen_string_literal: true

require File.expand_path("../Abstract/abstract-php-extension", __dir__)

# Class for Mailparse Extension
class MailparseAT86 < AbstractPhpExtension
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
    manifest_sha256 "4ed4ff6865dc3a70a2a58a6acb535b7b52f53736f00d265933c48d9c85075ec8"
    sha256 cellar: :any_skip_relocation, arm64_golden_gate: "704af7e79b685c65faff77d399d49b068ba581de097e326081cc67f54b057faf"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:       "c4bf8ceccde2616528bba4dcfd561c8afe7689149a7fcdee047ce15fd0e22391"
    sha256 cellar: :any_skip_relocation, arm64_sequoia:     "2b72c11f969441d7bc9a715b074111635d28f188b9609c941759c6656b7e51f0"
    sha256 cellar: :any,                 arm64_linux:       "b7322cf23281b634daf3852eeda21ee9b82ec46b970d5fac05baaafa360c3d87"
    sha256 cellar: :any,                 x86_64_linux:      "7aeb4d22af2f9f4a7f160cb2e529f7a3def39b25e9d7d765bd434f88ae1db111"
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
