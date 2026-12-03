# typed: true
# frozen_string_literal: true

require File.expand_path("../Abstract/abstract-php-extension", __dir__)

# Class for Mailparse Extension
class MailparseAT84 < AbstractPhpExtension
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
    manifest_sha256 "8d584c24f8f281b78d2f9802fcd9e5c953d53577468e72f7c3be08cb27c1f152"
    sha256 cellar: :any_skip_relocation, arm64_golden_gate: "9dee1ea20c7649f90306c441b4ba8c305ab8a9e10f212dace3a1d4a3bf96a67e"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:       "ee598118fc3c5d2900cc086cc766f930e8867d925eb4426790bcab0009d95441"
    sha256 cellar: :any_skip_relocation, arm64_sequoia:     "e0b894efed2368d3db5c5987509e97dccbdc2ae163fa7b6ff1037169b63512a0"
    sha256 cellar: :any,                 arm64_linux:       "e24706c57dfeeec64b544f2d213a8379e4f2028bafa45983cb9db55c964b1b72"
    sha256 cellar: :any,                 x86_64_linux:      "786452d5ba0e6afd544db88927aa127998bdd55a9647a7047fff0deee6457cc9"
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
