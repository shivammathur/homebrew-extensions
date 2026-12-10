# typed: true
# frozen_string_literal: true

require File.expand_path("../Abstract/abstract-php-extension", __dir__)

# Class for Amqp Extension
class AmqpAT85 < AbstractPhpExtension
  init
  desc "Amqp PHP extension"
  homepage "https://github.com/php-amqp/php-amqp"
  url "https://github.com/php-amqp/php-amqp/archive/refs/tags/v2.3.0.tar.gz"
  sha256 "a4d90728f50fc78536d0faf6b58ad60d93a9cc34f8392b6647637f7aa1bcd3b8"
  head "https://github.com/php-amqp/php-amqp.git", branch: "latest"
  license "PHP-3.01"

  livecheck do
    url "https://pecl.php.net/rest/r/amqp/allreleases.xml"
    regex(/<v>(\d+\.\d+\.\d+(?:\.\d+)?)(?=<)/i)
  end

  bottle do
    root_url "https://ghcr.io/v2/shivammathur/extensions"
    manifest_sha256 "8e8007644c8bd7841576395cedcb1f396845d13021afd4e8d4b38c4945374570"
    sha256 cellar: :any, arm64_golden_gate: "605cc6bd3397d57f9a323ec5741943f93576bfa1897d3ad31e56a86c4e855b8f"
    sha256 cellar: :any, arm64_tahoe:       "26e017fa769a4929858ab7c987d4cb848d7aaa37973a6d3934a648f2beb822f3"
    sha256 cellar: :any, arm64_sequoia:     "95273ec5356354b9863e0606b3d9286177ee81b5352e2a98aed8c38d11e99ac7"
    sha256 cellar: :any, arm64_linux:       "c8bc10e41482321f23337605a931e05892b233b999aaa336aef2d6b170661764"
    sha256 cellar: :any, x86_64_linux:      "ee5998fb55a73f4da0f1975902f0e75a135033818a491babb675f3e72fd8130c"
  end

  depends_on "rabbitmq-c"

  def install
    args = %W[
      --with-amqp=shared
      --with-librabbitmq-dir=#{Utils::Path.formula_opt_prefix("rabbitmq-c")}
    ]
    patch_spl_symbols
    safe_phpize
    system "./configure", "--prefix=#{prefix}", phpconfig, *args
    system "make"
    prefix.install "modules/#{extension}.so"
    write_config_file
  end
end
