# typed: true
# frozen_string_literal: true

require File.expand_path("../Abstract/abstract-php-extension", __dir__)

# Class for Amqp Extension
class AmqpAT74 < AbstractPhpExtension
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
    manifest_sha256 "9d81c220df55d20b13a6d56cb3b51734e2ce12812215090cab9bc1da91b9212c"
    sha256 cellar: :any, arm64_golden_gate: "2871fe316508ee834d3a817b470ebb76cac3decf9e8e4aa3bfc35a90a4c05be0"
    sha256 cellar: :any, arm64_tahoe:       "e392a6c928f35eda9eebf1d5655407bf07e36358926958201dcccc31e29568c6"
    sha256 cellar: :any, arm64_sequoia:     "fa7d45f34a6f919f84cf59826adc65e2ff7c7c946be28736a4e7a7266a186061"
    sha256 cellar: :any, arm64_linux:       "5df9d0ba615ab0f36cf03276f9407fd35e9c33f9cf55214715413f4eac3af67f"
    sha256 cellar: :any, x86_64_linux:      "872e11307c170b89bda610715cc3522ff1f0764e75477728ed87de02a681a8ec"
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
