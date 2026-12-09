# typed: true
# frozen_string_literal: true

require File.expand_path("../Abstract/abstract-php-extension", __dir__)

# Class for Amqp Extension
class AmqpAT82 < AbstractPhpExtension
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
    manifest_sha256 "d9b9876ee78a118e177bf3c4a983768dc93b9eba5fb03c1cb33386aaec971028"
    sha256 cellar: :any, arm64_golden_gate: "46ca73a4b2db4ff2955840f0d53e77d9d30d647332895e80c156465a32743877"
    sha256 cellar: :any, arm64_tahoe:       "18f0044ba499e8c78f8078f0cd4cba2912fd077abd1fcdeb3178a05cd5e46b16"
    sha256 cellar: :any, arm64_sequoia:     "c6e50aea8953af0ad6d0e5f15d3378ceaaff76fae7b30974a239cb704908f157"
    sha256 cellar: :any, arm64_linux:       "9d6726849f108b8355aa17ff9e6645de36dc29fb828c84471dc44c7e95289898"
    sha256 cellar: :any, x86_64_linux:      "309b73018b3e6363f3966a25ebf775894f5e5e0910b8f0c5781046c3dd102fba"
  end

  depends_on "rabbitmq-c"

  def install
    args = %W[
      --with-amqp=shared
      --with-librabbitmq-dir=#{Utils::Path.formula_opt_prefix("rabbitmq-c")}
    ]
    Dir.chdir "amqp-#{version}"
    patch_spl_symbols
    safe_phpize
    system "./configure", "--prefix=#{prefix}", phpconfig, *args
    system "make"
    prefix.install "modules/#{extension}.so"
    write_config_file
  end
end
