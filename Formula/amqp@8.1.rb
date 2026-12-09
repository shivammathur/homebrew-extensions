# typed: true
# frozen_string_literal: true

require File.expand_path("../Abstract/abstract-php-extension", __dir__)

# Class for Amqp Extension
class AmqpAT81 < AbstractPhpExtension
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
    manifest_sha256 "e6b5360c7961d1cc6302221a30d9160ae5cb0148b2aa42775fdb9823bb265dce"
    sha256 cellar: :any, arm64_golden_gate: "e3d7196ca67b2ee899c7310168802d76bc1f63398ae5a7c124274401dd29c161"
    sha256 cellar: :any, arm64_tahoe:       "02e2ae7be984a2ffa5f42614ce0250a737285ad2f6b717b36ecec360dc9e8d29"
    sha256 cellar: :any, arm64_sequoia:     "4bbf30cb99cfe8222620c69133a28730242ee0376d32c7dd54ebe9fa42be5a15"
    sha256 cellar: :any, arm64_linux:       "4f3a5170da12c891c2a20f7a5b7de77d42dacfbd6d2db7725225fc35724769a2"
    sha256 cellar: :any, x86_64_linux:      "725aa21f0325c4da61de71dde284a5ffefc3caa98bae9b27827a5c147e7a3fd7"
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
