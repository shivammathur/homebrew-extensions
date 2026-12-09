# typed: true
# frozen_string_literal: true

require File.expand_path("../Abstract/abstract-php-extension", __dir__)

# Class for Amqp Extension
class AmqpAT80 < AbstractPhpExtension
  init
  desc "Amqp PHP extension"
  homepage "https://github.com/php-amqp/php-amqp"
  url "https://pecl.php.net/get/amqp-2.3.0.tgz"
  sha256 "05120c822763743d5f2d527d9a57e6d570f00004f21872afc052d098ed0b621a"
  head "https://github.com/php-amqp/php-amqp.git", branch: "latest"
  license "PHP-3.01"

  livecheck do
    url "https://pecl.php.net/rest/r/amqp/allreleases.xml"
    regex(/<v>(\d+\.\d+\.\d+(?:\.\d+)?)(?=<)/i)
  end

  bottle do
    root_url "https://ghcr.io/v2/shivammathur/extensions"
    manifest_sha256 "bf3997c0e2935efb5035a4d9e51069abe9cae57c9f49c7515f3c682b06d33503"
    sha256 cellar: :any, arm64_golden_gate: "8d34f49c6e50124b473c94dba864c748bfd39fda72c4ad578d7713896877b815"
    sha256 cellar: :any, arm64_tahoe:       "a13b52f00fb675380061a4d0fa8eea7374154f6c1bc8455b612d775ded930497"
    sha256 cellar: :any, arm64_sequoia:     "00c31bba38bef3c8177d3fa5d65ae70d23deb87b1959aa185068b93099324496"
    sha256 cellar: :any, arm64_linux:       "dd077bf59b5e31d710e26a832d21237f03f3720e6a3bc3585123e767f320018e"
    sha256 cellar: :any, x86_64_linux:      "e60a16b4da0ce9c12d8b81a47f0fe553a1576b7fcdcda077452d170a60d2ab08"
  end

  depends_on "rabbitmq-c"

  def install
    args = %W[
      --with-amqp=shared
      --with-librabbitmq-dir=#{Utils::Path.formula_opt_prefix("rabbitmq-c")}
    ]
    Dir.chdir "amqp-#{version}"
    safe_phpize
    system "./configure", "--prefix=#{prefix}", phpconfig, *args
    system "make"
    prefix.install "modules/#{extension}.so"
    write_config_file
  end
end
