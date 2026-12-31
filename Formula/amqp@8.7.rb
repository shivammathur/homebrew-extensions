# typed: true
# frozen_string_literal: true

require File.expand_path("../Abstract/abstract-php-extension", __dir__)

# Class for Amqp Extension
class AmqpAT87 < AbstractPhpExtension
  init
  desc "Amqp PHP extension"
  homepage "https://github.com/php-amqp/php-amqp"
  url "https://github.com/php-amqp/php-amqp/archive/refs/tags/v2.3.0.tar.gz"
  sha256 "a4d90728f50fc78536d0faf6b58ad60d93a9cc34f8392b6647637f7aa1bcd3b8"
  revision 1
  head "https://github.com/php-amqp/php-amqp.git", branch: "latest"
  license "PHP-3.01"

  livecheck do
    url "https://pecl.php.net/rest/r/amqp/allreleases.xml"
    regex(/<v>(\d+\.\d+\.\d+(?:\.\d+)?)(?=<)/i)
  end

  bottle do
    root_url "https://ghcr.io/v2/shivammathur/extensions"
    manifest_sha256 "8a857f3cf0c1fe7c1e7f8082f9b4cbd53d4b57a8dd7668eb97a3f31af9cdd039"
    sha256 cellar: :any, arm64_golden_gate: "b076adce9066b8562b9604b2f58d8178ed00cb7b43360f6dc7fa9f6f13d9f295"
    sha256 cellar: :any, arm64_tahoe:       "0935d539512dbb3218619576daa31de98df735dc58f13ca7a7f675bfeac2c523"
    sha256 cellar: :any, arm64_sequoia:     "13bd602304bdf789633f5683ae486a6ef62d296be0c2589e62ae1f5b6e9433eb"
    sha256 cellar: :any, arm64_linux:       "a5554aaaddfac98108ff92b5b3191c4457cffddbc5b957aafb4a51bdecd86195"
    sha256 cellar: :any, x86_64_linux:      "a9fea3db2fcc715db1ceccf7e869969f487e5a70cf4307e346e0618cf1aca50b"
  end

  depends_on "rabbitmq-c"

  def install
    args = %W[
      --with-amqp=shared
      --with-librabbitmq-dir=#{Utils::Path.formula_opt_prefix("rabbitmq-c")}
    ]
    # PHP 8.7 removed ZEND_RETURN_VALUE; arginfo uses 0 for return-by-value.
    inreplace %w[
      amqp_basic_properties.c
      amqp_channel.c
      amqp_connection.c
      amqp_connection_io.c
      amqp_decimal.c
      amqp_envelope.c
      amqp_exchange.c
      amqp_queue.c
      amqp_timestamp.c
      amqp_value.c
    ], "ZEND_RETURN_VALUE", "0"
    safe_phpize
    system "./configure", "--prefix=#{prefix}", phpconfig, *args
    system "make"
    prefix.install "modules/#{extension}.so"
    write_config_file
  end
end
