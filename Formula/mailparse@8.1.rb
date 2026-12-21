# typed: true
# frozen_string_literal: true

require File.expand_path("../Abstract/abstract-php-extension", __dir__)

# Class for Mailparse Extension
class MailparseAT81 < AbstractPhpExtension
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
    manifest_sha256 "c93e1545cd071c1ca2577b01e0eee93f57d5f1aceac98c17ebb4639d9b740692"
    sha256 cellar: :any_skip_relocation, arm64_golden_gate: "98ce5023f10283d73ed8382fa6551ec0d846bf92322043679d17535cea202f04"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:       "f41631c62353b1534c78b00f9b2e64ff2e6596e539b57188bf1a4516dcb3eda1"
    sha256 cellar: :any_skip_relocation, arm64_sequoia:     "182c4cfa2c72472377e96935a761ac4f0f2f546d50b05c2bfc1a8caf8f5ae0bd"
    sha256 cellar: :any,                 arm64_linux:       "7cdb1e76682e0d1c486764e27f8bbfdd12ad6e282cf59486c2e3db6b15e0b53b"
    sha256 cellar: :any,                 x86_64_linux:      "5eaf7e46e43547655e400e3839b4ef08316bd0e5ee3de0fb7b10d3352efaf36b"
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
