# typed: true
# frozen_string_literal: true

require File.expand_path("../Abstract/abstract-php-extension", __dir__)

# Class for Amqp Extension
class AmqpAT86 < AbstractPhpExtension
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
    manifest_sha256 "320e15d66c6f8a09bd60dd4d6a1b45532ebc1313a2f695d9e278c55a8308ce30"
    sha256 cellar: :any, arm64_golden_gate: "c86af5114fbe88a6645969e35aeaf24b2f12882e8e494bfe627c0c82d4b72a72"
    sha256 cellar: :any, arm64_tahoe:       "4a4b75f520f45e5aab74180aeaffe424d1927ffeaa9ab1c77431f36794ff9bac"
    sha256 cellar: :any, arm64_sequoia:     "4ec9df987b781c6aaedbc1a81e218f206130572a58d9992098d9a5dbc93cfba3"
    sha256 cellar: :any, arm64_linux:       "a05214e118c36230a882ae8aedea4c1a33764164b0262f5ff0d19cbcf1e9add4"
    sha256 cellar: :any, x86_64_linux:      "a85123111724a2fce0c4c5b1f60bbeb6d55add607280ad6e727e586ceb969e64"
  end

  depends_on "rabbitmq-c"

  def install
    args = %W[
      --with-amqp=shared
      --with-librabbitmq-dir=#{Utils::Path.formula_opt_prefix("rabbitmq-c")}
    ]
    safe_phpize
    system "./configure", "--prefix=#{prefix}", phpconfig, *args
    system "make"
    prefix.install "modules/#{extension}.so"
    write_config_file
  end
end
