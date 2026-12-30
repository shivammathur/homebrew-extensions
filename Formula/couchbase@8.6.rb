# typed: true
# frozen_string_literal: true

require File.expand_path("../Abstract/abstract-php-extension", __dir__)

# Class for Couchbase Extension
class CouchbaseAT86 < AbstractPhpExtension
  init
  desc "Couchbase PHP extension"
  homepage "https://github.com/couchbase/couchbase-php-client"
  url "https://pecl.php.net/get/couchbase-4.6.0.tgz"
  sha256 "75c692523b31201e4c6ebb753229f7b5b465eb87e42e2573e573b11225d9e2e4"
  revision 2
  head "https://github.com/couchbase/couchbase-php-client.git", branch: "main"
  license "Apache-2.0"

  livecheck do
    url "https://pecl.php.net/rest/r/couchbase/allreleases.xml"
    regex(/<v>(\d+\.\d+\.\d+(?:\.\d+)?)(?=<)/i)
  end

  bottle do
    root_url "https://ghcr.io/v2/shivammathur/extensions"
    manifest_sha256 "2949975bd8a9a166fda90118b954bb14cf9f99471d783e36f0e4d53f806c8430"
    sha256 cellar: :any, arm64_golden_gate: "403bfd94ce0b2f45c8fbe0c61b8229eb73bb6a52aafba9329000af956ebbebe2"
    sha256 cellar: :any, arm64_tahoe:       "ebe4e9d42684aa2cd4bcc021699afdd5e3a1477a53bc497ac672f8bcb0c37dc0"
    sha256 cellar: :any, arm64_sequoia:     "1844e8a808f215c36410d9cb8a584ae1863988fb35ed17356aabf8d7b43b5765"
    sha256 cellar: :any, arm64_linux:       "d7587926021fe57daa8ad0c9bdf15210799b2d47f5cb536dc3bce5673f7e02d6"
    sha256 cellar: :any, x86_64_linux:      "d2a5bb0d8d4a8305508bb3f7c96d887e80bd8ab2557bf2dbfef65337e2f27ec9"
  end

  depends_on "cmake" => :build
  depends_on "openssl@4"
  depends_on "zlib"

  on_linux do
    depends_on "gcc" # C++17
  end

  fails_with gcc: "7"

  def install
    ENV["OPENSSL_ROOT_DIR"] = formula_opt_prefix("openssl@4").to_s
    ENV["CURL_SSL_BACKEND"] = "SecureTransport"
    Dir.chdir "couchbase-#{version}"
    inreplace "src/php_couchbase.cxx", "zend_parse_parameters_none_throw", "zend_parse_parameters_none"
    safe_phpize
    inreplace "configure",
              "EXTENSION_DIR=$($PHP_CONFIG --extension-dir 2>/dev/null)",
              "EXTENSION_DIR=#{prefix}"
    inreplace "Makefile.frag",
              '-DCMAKE_C_COMPILER="$(CC_PATH)"',
              '-DCMAKE_C_COMPILER="$(CC_PATH)" -DCMAKE_POLICY_VERSION_MINIMUM=3.5'
    system "./configure", "--prefix=#{prefix}", phpconfig, "--enable-couchbase"
    system "make"
    system "make", "phpincludedir=#{include}/php", "install"
    write_config_file
  end
end
