# typed: true
# frozen_string_literal: true

require File.expand_path("../Abstract/abstract-php-extension", __dir__)

# Class for Mailparse Extension
class MailparseAT82 < AbstractPhpExtension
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
    manifest_sha256 "821b697cc5a36136d3ad0ae1f6496fbcac801344895a820b5732447f86d121bc"
    sha256 cellar: :any_skip_relocation, arm64_golden_gate: "98cdf28f24eacd52ccf46305a933163cfad5e5a709965c6fb72b0c54f650bfb1"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:       "93519dce986cc27f684e947c96b5c2f74d06169f816d35a82cdf2444f5eb421c"
    sha256 cellar: :any_skip_relocation, arm64_sequoia:     "4d5c750e0dc38498bc723bf03b9de1d6987698df8375c41b98933587681fe080"
    sha256 cellar: :any,                 arm64_linux:       "4a6886c13b872f0e14b7db3bc458f4e2f743c51b7f2524d0dc6b5475f2670086"
    sha256 cellar: :any,                 x86_64_linux:      "b736ea85db9c1a05d7ec13c047a83cece9aa397597fc87f0743c3159bd34ae16"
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
