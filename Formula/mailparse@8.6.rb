# typed: true
# frozen_string_literal: true

require File.expand_path("../Abstract/abstract-php-extension", __dir__)

# Class for Mailparse Extension
class MailparseAT86 < AbstractPhpExtension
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
    manifest_sha256 "defb3249435bd0751fe201a47bebe7358e6a2c12856d06f9b1811c6825c1c5c7"
    sha256 cellar: :any_skip_relocation, arm64_golden_gate: "772d8a8e0ecc040b14594fc75e24a6f0b949be3916de783c68631d190742237e"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:       "2224d78aac453342734071f8d3d412305a45d44ff90d899941fd1be0cbd32b51"
    sha256 cellar: :any_skip_relocation, arm64_sequoia:     "b5eb2dd369b16d24b3975af12ae80878da133c2617abadbda7df3ec4ee84b028"
    sha256 cellar: :any,                 arm64_linux:       "a2b4a0be8437c1c4da94638e30d14db35809ec4217115817ffde4e160af0b85c"
    sha256 cellar: :any,                 x86_64_linux:      "cd96481bc8637f55e623d5c9b6dd402909fe31b565ceb0e8f0f366f6ce5be033"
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
