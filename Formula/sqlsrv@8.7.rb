# typed: true
# frozen_string_literal: true

require File.expand_path("../Abstract/abstract-php-extension", __dir__)

# Class for Sqlsrv Extension
class SqlsrvAT87 < AbstractPhpExtension
  init
  desc "Sqlsrv PHP extension"
  homepage "https://github.com/Microsoft/msphpsql"
  url "https://pecl.php.net/get/sqlsrv-5.13.3.tgz"
  sha256 "1c3092ca793bb67002ca022c412aacabb79a3297ee7005e3b7cc91b1e7166d22"
  revision 3
  head "https://github.com/Microsoft/msphpsql.git", branch: "dev"
  license "MIT"

  livecheck do
    url "https://pecl.php.net/rest/r/sqlsrv/allreleases.xml"
    regex(/<v>(\d+\.\d+\.\d+(?:\.\d+)?)(?=<)/i)
  end

  bottle do
    root_url "https://ghcr.io/v2/shivammathur/extensions"
    manifest_sha256 "da8f3166388c64a9c9832e4ff741e8930255fe9d8e17a2b878299afb006f1ddf"
    sha256 cellar: :any, arm64_golden_gate: "d2c37ce8203b9b8c03db0123ffd17959f6ca0d85f1139360acdaf2165363a26b"
    sha256 cellar: :any, arm64_tahoe:       "2c55b086efe29010b682e04ff9a6a6ab1647fae1f786adde88ee7cbb4f2b5fd0"
    sha256 cellar: :any, arm64_sequoia:     "551dc9b254ef8be257ef40d531e1bcb880ddc6a42259a2c622c844e35f61d90d"
    sha256 cellar: :any, arm64_linux:       "c86342dd1a07fd7125957ef2ae6cb0ac78ecd6307b09dbe20838ea549ecec55d"
    sha256 cellar: :any, x86_64_linux:      "66a0701e718868af7102376d691d2f2a5bc8645b2027fbf45ef31f888418225b"
  end

  depends_on "unixodbc"

  def install
    Dir.chdir "sqlsrv-#{version}"
    inreplace "shared/core_stream.cpp" do |s|
      s.gsub! "php_stream_context* STREAMS_DC", "php_stream_context* context STREAMS_DC"
      s.gsub! "php_stream_wrapper_log_error(wrapper, options,",
              "php_stream_wrapper_log_warn(wrapper, context, options, InvalidParam,"
    end
    inreplace "init.cpp" do |s|
      s.gsub! "INI_BOOL( warnings_as_errors )", "zend_ini_bool_literal(INI_PREFIX INI_WARNINGS_RETURN_AS_ERRORS)"
      s.gsub! "INI_INT( severity )", "zend_ini_long_literal(INI_PREFIX INI_LOG_SEVERITY)"
      s.gsub! "INI_INT( subsystems )", "zend_ini_long_literal(INI_PREFIX INI_LOG_SUBSYSTEMS)"
      s.gsub! "INI_INT( buffered_limit )", "zend_ini_long_literal(INI_PREFIX INI_BUFFERED_QUERY_LIMIT)"
      s.gsub! "INI_INT(set_locale_info)", "zend_ini_long_literal(INI_PREFIX INI_SET_LOCALE_INFO)"
    end
    # PHP 8.7 requires consistent designated initializers in C++.
    inreplace "init.cpp", /STANDARD_MODULE_HEADER,.*?STANDARD_MODULE_PROPERTIES_EX/m, <<~EOS
      STANDARD_MODULE_HEADER,
      .name = "sqlsrv",
      .functions = sqlsrv_functions,
      .module_startup_func = PHP_MINIT(sqlsrv),
      .module_shutdown_func = PHP_MSHUTDOWN(sqlsrv),
      .request_startup_func = PHP_RINIT(sqlsrv),
      .request_shutdown_func = PHP_RSHUTDOWN(sqlsrv),
      .info_func = PHP_MINFO(sqlsrv),
      .version = VER_FILEVERSION_STR,
      PHP_MODULE_GLOBALS(sqlsrv),
      .build_id = ZEND_MODULE_BUILD_ID,
    EOS
    safe_phpize
    system "./configure", "--prefix=#{prefix}", phpconfig
    system "make"
    prefix.install "modules/#{extension}.so"
    write_config_file
    add_include_files
  end
end
