# typed: true
# frozen_string_literal: true

require File.expand_path("../Abstract/abstract-php-extension", __dir__)

# Class for Amqp Extension
class AmqpAT83 < AbstractPhpExtension
  init
  desc "Amqp PHP extension"
  homepage "https://github.com/php-amqp/php-amqp"
  url "https://pecl.php.net/get/amqp-2.3.0.tgz"
  sha256 "05120c822763743d5f2d527d9a57e6d570f00004f21872afc052d098ed0b621a"
  head "https://github.com/php-amqp/php-amqp.git", branch: "master"
  license "PHP-3.01"

  livecheck do
    url "https://pecl.php.net/rest/r/amqp/allreleases.xml"
    regex(/<v>(\d+\.\d+\.\d+(?:\.\d+)?)(?=<)/i)
  end

  bottle do
    root_url "https://ghcr.io/v2/shivammathur/extensions"
    manifest_sha256 "5c705c131c16d87a0879a83828f39d58d3946b2f789d47f0b65efe0317361b6a"
    sha256 cellar: :any, arm64_golden_gate: "21ad9e4c2a7e67374c167b3859abd958fa1389b79010c9ae69020ca2c5dd9a6a"
    sha256 cellar: :any, arm64_tahoe:       "27bae5daf649b82b384b4477c5f50f466f2f396c4c386bebfd3902b33414c7b7"
    sha256 cellar: :any, arm64_sequoia:     "d989000500648d186eff5a206dc51779b9f00a76668e33e48b467e502a46bdf7"
    sha256 cellar: :any, arm64_linux:       "90e32fa70301b992e0bde0394a570414722f50bef4b880ab4787b501ecf48883"
    sha256 cellar: :any, x86_64_linux:      "d0f28d326243447bf57440c2edd75cdc8fd9c5c36cd0403aa244bb83507a1159"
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
