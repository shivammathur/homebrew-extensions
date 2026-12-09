# typed: true
# frozen_string_literal: true

require File.expand_path("../Abstract/abstract-php-extension", __dir__)

# Class for Amqp Extension
class AmqpAT84 < AbstractPhpExtension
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
    manifest_sha256 "16ca4cf9dbfdac672d14d1e4d649e3763ab9acf51dafa1102f5d02907a968605"
    sha256 cellar: :any, arm64_golden_gate: "2aacfca448609047a04672941b3eee5047b1589545ad61964c6dec5e6b193bd3"
    sha256 cellar: :any, arm64_tahoe:       "a53ef5b6e0d21c3a4734de4db4192e6ebaff63cf8d8536c8fa69e4e423d78e9c"
    sha256 cellar: :any, arm64_sequoia:     "8789fe340578a00670faf9208abf662ce05443204d346097b0a98074b6537903"
    sha256 cellar: :any, arm64_linux:       "d1e520bc7c14133309132e7d8dfd28005050c23aeaa2735a5ac6a26a6087951b"
    sha256 cellar: :any, x86_64_linux:      "246744997a144275d447865df2469a29be7c88fa29f3dd9721cacf3d188fe0fe"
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
