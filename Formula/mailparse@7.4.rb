# typed: true
# frozen_string_literal: true

require File.expand_path("../Abstract/abstract-php-extension", __dir__)

# Class for Mailparse Extension
class MailparseAT74 < AbstractPhpExtension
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
    manifest_sha256 "6da65556c2b7e31a415021d7dfbac516f496363ccbd3d6f9737cee3854b96b3e"
    sha256 cellar: :any_skip_relocation, arm64_golden_gate: "4ca234eee3b04755d91b27cd1837c3b084393d9553d260eefa3287d0ebed8bb4"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:       "0aca8b0e35b068f2d45bb81a8d42c22a4ff1fc7c62271494dfa0929b449d0c6d"
    sha256 cellar: :any_skip_relocation, arm64_sequoia:     "6edece316dc72e9c676e8287cca60dde0428e1ebb3a9318883f1388c0d4c5ea5"
    sha256 cellar: :any,                 arm64_linux:       "ffd94dfedc4284f38312ce357041fdc3e5b5e84bcadd83ada51267354303492b"
    sha256 cellar: :any,                 x86_64_linux:      "a977f13cd8e9946133ac7a743ddff94ecf0e3f2af11c30da92dd2708e252b57b"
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
