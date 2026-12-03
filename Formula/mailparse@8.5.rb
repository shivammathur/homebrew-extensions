# typed: true
# frozen_string_literal: true

require File.expand_path("../Abstract/abstract-php-extension", __dir__)

# Class for Mailparse Extension
class MailparseAT85 < AbstractPhpExtension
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
    manifest_sha256 "6f2bd49c59ef13758027d0d465f646e3e1d16e73b7ab7add7546ca88fa271b63"
    sha256 cellar: :any_skip_relocation, arm64_golden_gate: "ba16ef2922b745977cf9438bedd52e2cdd1327ec00406c94de4949f19408260b"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:       "d5c6870811d9df75ebc29cf21bc4931bc75a2bc8881618d33f930ba3237a435b"
    sha256 cellar: :any_skip_relocation, arm64_sequoia:     "943429c7f68969e44079720343b09e5821ead15c355f5058384d5e068ed47d3d"
    sha256 cellar: :any,                 arm64_linux:       "186b9a2bfb6012fa4e09afad6d31aa0dd9d01d3c8ee2ffa7f8dc38737918297a"
    sha256 cellar: :any,                 x86_64_linux:      "cc3371bd6f84473a158a5804f9f063efbd1fa6b747b2b4d718a6548b163150a7"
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
