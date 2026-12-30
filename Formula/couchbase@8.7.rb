# typed: true
# frozen_string_literal: true

require File.expand_path("../Abstract/abstract-php-extension", __dir__)

# Class for Couchbase Extension
class CouchbaseAT87 < AbstractPhpExtension
  init
  desc "Couchbase PHP extension"
  homepage "https://github.com/couchbase/couchbase-php-client"
  url "https://pecl.php.net/get/couchbase-4.6.0.tgz"
  sha256 "75c692523b31201e4c6ebb753229f7b5b465eb87e42e2573e573b11225d9e2e4"
  revision 3
  head "https://github.com/couchbase/couchbase-php-client.git", branch: "main"
  license "Apache-2.0"

  livecheck do
    url "https://pecl.php.net/rest/r/couchbase/allreleases.xml"
    regex(/<v>(\d+\.\d+\.\d+(?:\.\d+)?)(?=<)/i)
  end

  bottle do
    root_url "https://ghcr.io/v2/shivammathur/extensions"
    manifest_sha256 "fe4a712cf39c8cc522d226af169a080292e94c57023545912dce167248643919"
    sha256 cellar: :any, arm64_golden_gate: "c0f14b45c097f210432fbfaa07fd00d7ddd49420433fefc54990516d0fa28172"
    sha256 cellar: :any, arm64_tahoe:       "7b205013c5d65d25c1b3395c7d9bfad48b721c86687a6d87094dfdc9617493a5"
    sha256 cellar: :any, arm64_sequoia:     "55d1405f7802ed8702a7b4fdf17d01b58b0280b81d09d8b45f9b95788affdbee"
    sha256 cellar: :any, arm64_linux:       "0f2abd4ecb4ec9680aa2d789bf36410a3dd28fd35247c6870bceb2c4abe5ec04"
    sha256 cellar: :any, x86_64_linux:      "74b89f62065e7ff48fb1f984464aaa4e9714406ceea693b069a69dbb9c1b32fe"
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
    # PHP 8.7 uses designated initializers and enum fields that C++ cannot initialize with integer zero.
    inreplace "src/php_couchbase.cxx", "ZEND_MOD_END", "{}"
    inreplace "src/php_couchbase.cxx", /STANDARD_MODULE_HEADER_EX,.*?STANDARD_MODULE_PROPERTIES_EX,/m, <<~EOS
      STANDARD_MODULE_HEADER_EX,
      .deps = php_couchbase_deps,
      .name = PHP_COUCHBASE_EXTENSION_NAME,
      .functions = couchbase_functions,
      .module_startup_func = PHP_MINIT(couchbase),
      .module_shutdown_func = PHP_MSHUTDOWN(couchbase),
      .request_startup_func = PHP_RINIT(couchbase),
      .request_shutdown_func = PHP_RSHUTDOWN(couchbase),
      .info_func = PHP_MINFO(couchbase),
      .version = PHP_COUCHBASE_VERSION,
      PHP_MODULE_GLOBALS(couchbase),
      .globals_ctor = PHP_GINIT(couchbase),
      .post_deactivate_func = ZEND_MODULE_POST_ZEND_DEACTIVATE_N(couchbase),
      .build_id = ZEND_MODULE_BUILD_ID,
    EOS
    inreplace "src/wrapper/logger.cxx", "zend_atomic_bool_store_ex", "atomic_store"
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
