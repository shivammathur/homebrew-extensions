# typed: true
# frozen_string_literal: true

require File.expand_path("../Abstract/abstract-php-extension", __dir__)

# Class for Pdo_sqlsrv Extension
class PdoSqlsrvAT87 < AbstractPhpExtension
  init
  desc "pdo_sqlsrv PHP extension"
  homepage "https://github.com/Microsoft/msphpsql"
  url "https://pecl.php.net/get/pdo_sqlsrv-5.13.3.tgz"
  sha256 "198a7b37da0658d36a93d158a0ec179b137b3a4d241c90a6650ae9ee8f91ec4a"
  revision 3
  head "https://github.com/Microsoft/msphpsql.git", branch: "dev"
  license "MIT"

  livecheck do
    url "https://pecl.php.net/rest/r/pdo_sqlsrv/allreleases.xml"
    regex(/<v>(\d+\.\d+\.\d+(?:\.\d+)?)(?=<)/i)
  end

  bottle do
    root_url "https://ghcr.io/v2/shivammathur/extensions"
    manifest_sha256 "955f7eea1164dfa658fdf2bdccffd4d2b69584c2effdac953f1e307895d28b80"
    sha256 cellar: :any, arm64_golden_gate: "2dde9e6bb1ab4365d3d19a2d483f93fd9deb0852a4b89af8fa1353f18085f115"
    sha256 cellar: :any, arm64_tahoe:       "1fc896908c179b21bad634fc03bf20e15340954ffaf882875a7e28ff5a8336f3"
    sha256 cellar: :any, arm64_sequoia:     "b62701f48349118ddd22ee71f67c69452ec2770743106539cae886b6c1b86ef2"
    sha256 cellar: :any, arm64_linux:       "aa1410e21b3e557b4381baf8c619eebd40df36f2e3c73d71d2731972ab6ab3de"
    sha256 cellar: :any, x86_64_linux:      "6cee8500bc061a5cf35049e59d47d9cdffb2f311e18c31dccde324b1d094f16c"
  end

  depends_on "unixodbc"

  def install
    Dir.chdir "pdo_sqlsrv-#{version}"
    inreplace "shared/core_stream.cpp" do |s|
      s.gsub! "php_stream_context* STREAMS_DC", "php_stream_context* context STREAMS_DC"
      s.gsub! "php_stream_wrapper_log_error(wrapper, options,",
              "php_stream_wrapper_log_warn(wrapper, context, options, InvalidParam,"
    end
    # PHP 8.7 requires consistent designated initializers in C++.
    inreplace "pdo_init.cpp", /STANDARD_MODULE_HEADER_EX,.*?STANDARD_MODULE_PROPERTIES_EX/m, <<~EOS
      STANDARD_MODULE_HEADER_EX,
      .deps = pdo_sqlsrv_depends,
      .name = "pdo_sqlsrv",
      .functions = pdo_sqlsrv_functions,
      .module_startup_func = PHP_MINIT(pdo_sqlsrv),
      .module_shutdown_func = PHP_MSHUTDOWN(pdo_sqlsrv),
      .request_startup_func = PHP_RINIT(pdo_sqlsrv),
      .request_shutdown_func = PHP_RSHUTDOWN(pdo_sqlsrv),
      .info_func = PHP_MINFO(pdo_sqlsrv),
      .version = VER_FILEVERSION_STR,
      PHP_MODULE_GLOBALS(pdo_sqlsrv),
      .build_id = ZEND_MODULE_BUILD_ID,
    EOS
    safe_phpize
    system "./configure", "--prefix=#{prefix}", phpconfig, "--with-pdo_sqlsrv"
    system "make"
    prefix.install "modules/#{extension}.so"
    write_config_file
    add_include_files
  end
end
