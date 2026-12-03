# typed: true
# frozen_string_literal: true

require File.expand_path("../Abstract/abstract-php-extension", __dir__)

# Class for Mailparse Extension
class MailparseAT82 < AbstractPhpExtension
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
    manifest_sha256 "9eb424eda2eb2f3dd1c5a9d5118e2058742dcfb543e37a9b9c9ea5d6d95cd579"
    sha256 cellar: :any_skip_relocation, arm64_golden_gate: "4b2acc2dfe0268389284bb0ed174ec2d7ad866bfc502ef690432c61e5f265799"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:       "6296bc2419c83e07e7eddce43cd73a0bb99322a46c699150651bfec6940814f9"
    sha256 cellar: :any_skip_relocation, arm64_sequoia:     "055900d26f1073bd568c5ce40f0ba675814a204e320a4d6ab16f6b36389c4c7a"
    sha256 cellar: :any,                 arm64_linux:       "452b0bf1eac93c349d8c164cfa6b7045e37120dba154bf478907d2d3166dca37"
    sha256 cellar: :any,                 x86_64_linux:      "509b5b87b6cdc8f5979eea99b6dde6488c197d814c5da7300d722e2ba5e5005b"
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
