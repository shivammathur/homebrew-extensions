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
    manifest_sha256 "3c0d4efde50b53202d4e0995bea5954b8b8155ef17aafaad683924de1ae0e7f5"
    sha256 cellar: :any, arm64_golden_gate: "5f5223278f08d5e1e002b887bc231729863b761d42aa4161e9702e39dee160ce"
    sha256 cellar: :any, arm64_tahoe:       "3d5c566d32a4f4744e81c69da44c73d584946612eae0681d1d92334ef3c574d8"
    sha256 cellar: :any, arm64_sequoia:     "fa1bb6deec5618b9cce6e283c6bed6f95a875f1f105bdf1273c7f01e3dfcf15b"
    sha256 cellar: :any, arm64_linux:       "cf789985ee1b6cb7de8802265431c6f2287e1981b7f17de2e9d4571a3940db3f"
    sha256 cellar: :any, x86_64_linux:      "2e67b7e5df24d26dadc4338bf1219edf820b546955b7a12386ecd04db98904a4"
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
