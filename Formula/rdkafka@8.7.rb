# typed: true
# frozen_string_literal: true

require File.expand_path("../Abstract/abstract-php-extension", __dir__)

# Class for Rdkafka Extension
class RdkafkaAT87 < AbstractPhpExtension
  init
  desc "Rdkafka PHP extension"
  homepage "https://github.com/arnaud-lb/php-rdkafka"
  url "https://pecl.php.net/get/rdkafka-6.0.5.tgz"
  sha256 "0af6b665c963c8c7d1109cec738034378d9c8863cbf612c0bd3235e519a708f1"
  revision 3
  head "https://github.com/arnaud-lb/php-rdkafka.git", branch: "6.x"
  license "MIT"

  livecheck do
    url "https://pecl.php.net/rest/r/rdkafka/allreleases.xml"
    regex(/<v>(\d+\.\d+\.\d+(?:\.\d+)?)(?=<)/i)
  end

  bottle do
    root_url "https://ghcr.io/v2/shivammathur/extensions"
    manifest_sha256 "f53f2fcf7169001f847ab637a5f6e328e5dd2c127cffdb1c0cc1df1732e52858"
    sha256 cellar: :any, arm64_golden_gate: "38d06f9773d8742d42ede48d29e3ac05b88642014e248abbd4be449cdf18d408"
    sha256 cellar: :any, arm64_tahoe:       "8b6bded4e40cfe45797534956268f7b2a4c11006fc28c5ad9bfa85128c0e3ce7"
    sha256 cellar: :any, arm64_sequoia:     "f24a906c86b8d80c5e8c34b1bd82a7045b03ebcf39eae08f0e35ec9600937720"
    sha256 cellar: :any, arm64_linux:       "c5f2b91c7403d404c953db0f8b063439fc319b824be2249b7cb840922c040dbf"
    sha256 cellar: :any, x86_64_linux:      "69ff854fa9c3b5e31517e654aa5b610728afd4a717966b27be1906320c1844d7"
  end

  depends_on "librdkafka"

  def install
    Dir.chdir "rdkafka-#{version}"
    patch_spl_symbols
    inreplace %w[
      conf.c
      kafka_consumer.c
      metadata.c
      metadata_broker.c
      metadata_collection.c
      metadata_partition.c
      metadata_topic.c
      php_rdkafka_priv.h
      queue.c
      rdkafka.c
      topic.c
      topic_partition.c
    ], "XtOffsetOf", "offsetof"
    inreplace %w[
      metadata_broker.c
      metadata_collection.c
      metadata_partition.c
      metadata_topic.c
    ], "zval_dtor", "zval_ptr_dtor_nogc"
    inreplace "rdkafka.c", "EMPTY_SWITCH_DEFAULT_CASE()", "default: ZEND_UNREACHABLE()"
    safe_phpize
    system "./configure", "--prefix=#{prefix}", phpconfig, "--with-rdkafka=#{Utils::Path.formula_opt_prefix("librdkafka")}"
    system "make"
    prefix.install "modules/#{extension}.so"
    write_config_file
    add_include_files
  end
end
