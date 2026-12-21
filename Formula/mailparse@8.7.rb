# typed: true
# frozen_string_literal: true

require File.expand_path("../Abstract/abstract-php-extension", __dir__)

# Class for Mailparse Extension
class MailparseAT87 < AbstractPhpExtension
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
    manifest_sha256 "c57668e29fc832a378b45bcca56fe1d96676b72842f43a8ce780d7e021e08d54"
    sha256 cellar: :any_skip_relocation, arm64_golden_gate: "d36fe0f466d77147b28d05d6f859f8d19c56a7e393ab6e84d5239f54923c4774"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:       "4d216fcbdf2ef7e583dcfca492c07fe97c8c231fb819ecf11a6ab4dc0a877eee"
    sha256 cellar: :any_skip_relocation, arm64_sequoia:     "67159af98b0e54c27c17df9e374427789e097dbd387438d9d55bcaa53a07b380"
    sha256 cellar: :any,                 arm64_linux:       "742605a73ebae279b00320c1383b0ed71019b794619b0a2481e959a695695381"
    sha256 cellar: :any,                 x86_64_linux:      "7746941c51aa69ac8f6ed55e4b0e00daf37d32448ccdf908e70a464c160c4d38"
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
