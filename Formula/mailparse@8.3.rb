# typed: true
# frozen_string_literal: true

require File.expand_path("../Abstract/abstract-php-extension", __dir__)

# Class for Mailparse Extension
class MailparseAT83 < AbstractPhpExtension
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
    manifest_sha256 "1e872946b3a94f2191571ce7fa2dc435b85b4be4ec73aba89c50334345987aad"
    sha256 cellar: :any_skip_relocation, arm64_golden_gate: "3f96bf8b6a4f83707d3ff9f8972a07d8809be786377ea0f44f7a51b7bbd0245a"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:       "b7b6c62ae7291718ad59d6a1a8ba9b88572adacc7788a4a8df4fcd1ab71b50e7"
    sha256 cellar: :any_skip_relocation, arm64_sequoia:     "50ac480ad912a5677488956f85810b4dda12e4a4eed4a23a94637a6ed2a63d1f"
    sha256 cellar: :any,                 arm64_linux:       "521599dfdfa5a0326dabeceba26cb5ac14e6817cc9629a8139eafe8396d4c341"
    sha256 cellar: :any,                 x86_64_linux:      "beee004ed05a8267a9414217eedd8b4e19631ef6680ff0f5c4b7956688783740"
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
