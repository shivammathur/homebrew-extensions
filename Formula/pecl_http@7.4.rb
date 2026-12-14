# typed: true
# frozen_string_literal: true

require File.expand_path("../Abstract/abstract-php-extension", __dir__)

# Class for Pecl_http Extension
class PeclHttpAT74 < AbstractPhpExtension
  init
  desc "Pecl_http PHP extension"
  homepage "https://github.com/m6w6/ext-http"
  url "https://pecl.php.net/get/pecl_http-3.3.0.tgz"
  sha256 "9194524be3997328b6788ef37e37485253e03eadc4bf51abd740358d03d2f536"
  head "https://github.com/m6w6/ext-http.git", branch: "master"
  license "BSD-2-Clause"
  revision 6

  bottle do
    root_url "https://ghcr.io/v2/shivammathur/extensions"
    manifest_sha256 "0b56d5ff6192431b0a024e55e53de9a83efe03894cc00762e671274f38e52fe3"
    sha256 cellar: :any, arm64_golden_gate: "c1303e2fc1647fddcc80d06ff77b7c53e3d1115f804009da4866be6317822e4c"
    sha256 cellar: :any, arm64_tahoe:       "c7645d0da0e9dfc141882706aa81fda5c8e22c5495c8d8a70fe994d3ae02c523"
    sha256 cellar: :any, arm64_sequoia:     "46053c522b5f0f4af4c42096e8c09229fac56ce01648ffcbd253a7a023ba10e1"
    sha256 cellar: :any, arm64_linux:       "cedb97ba9b2b5b1aa2fd260a96b2214da4cdf50604c4ea7ed30eb1b655fc891e"
    sha256 cellar: :any, x86_64_linux:      "af429b6d7684c4e7555e6d7ab9ce393ab405a72f112b9a25c741298bb4d33055"
  end

  depends_on "brotli"
  depends_on "curl"
  depends_on "icu4c@79"
  depends_on "libevent"
  depends_on "libidn2"
  depends_on "openssl@4"
  depends_on "shivammathur/extensions/propro@7.4"
  depends_on "shivammathur/extensions/raphf@7.4"
  depends_on "zlib"

  priority "30"

  def install
    args = %W[
      --with-http
      --with-http-libicu-dir=#{Utils::Path.formula_opt_prefix("icu4c@79")}
      --with-http-zlib-dir=#{Utils::Path.formula_opt_prefix("zlib")}
    ]
    extra_includes = %W[
      -I#{Utils::Path.formula_opt_include("shivammathur/extensions/propro@7.4")}/php
      -I#{Utils::Path.formula_opt_include("shivammathur/extensions/raphf@7.4")}/php
    ]
    # Work around to support `icu4c` 75, which needs C++17.
    ENV.append "CXX", "-std=c++17"
    ENV.libcxx if ENV.compiler == :clang
    ENV["EXTRA_INCLUDES"] = extra_includes * " "
    Dir.chdir "pecl_http-#{version}"
    inreplace "src/php_http_api.h", "ext/raphf", "ext/raphf@7.4"
    inreplace "src/php_http_api.h", "ext/propro", "ext/propro@7.4"
    inreplace "src/php_http_client_curl.h", "void *(*init)();",
              "void *(*init)(php_http_client_t *client, void *user_data);"
    inreplace "src/php_http_client_curl_event.c", "php_http_client_curl_event_init(php_http_client_t *client)",
              "php_http_client_curl_event_init(php_http_client_t *client, void *user_data)"
    safe_phpize
    system "./configure", "--prefix=#{prefix}", phpconfig, *args
    system "make"
    prefix.install "modules/#{extension}.so"
    write_config_file
  end
end
