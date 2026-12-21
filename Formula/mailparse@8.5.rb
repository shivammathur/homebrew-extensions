# typed: true
# frozen_string_literal: true

require File.expand_path("../Abstract/abstract-php-extension", __dir__)

# Class for Mailparse Extension
class MailparseAT85 < AbstractPhpExtension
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
    manifest_sha256 "951150a222acab92129dce06736f898baa4f8d28ef260780d007c09625fe9be4"
    sha256 cellar: :any_skip_relocation, arm64_golden_gate: "f511614316981347404e8682f177422a3918d4f852921adaef839b62a4b42b75"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:       "6e061bda2fd1285e846dd8c3b94b1b7d9b6991942bd75f9fb379b8be903ade51"
    sha256 cellar: :any_skip_relocation, arm64_sequoia:     "73b58d7a8b233fdd4ebde9cb7d4862aaef11ea963e6a16ee428bf0e4756ee5c3"
    sha256 cellar: :any,                 arm64_linux:       "fd407a57c2e77fd5209defebca3f96f2506a78c82de9e27bd6b2408b12a49a33"
    sha256 cellar: :any,                 x86_64_linux:      "c50884892575c4371b1ac70d141c07ca95b4667c1d289715089f5b8598d398d2"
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
