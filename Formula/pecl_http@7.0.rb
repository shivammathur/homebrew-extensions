# typed: true
# frozen_string_literal: true

require File.expand_path("../Abstract/abstract-php-extension", __dir__)

# Class for Pecl_http Extension
class PeclHttpAT70 < AbstractPhpExtension
  init
  desc "Pecl_http PHP extension"
  homepage "https://github.com/m6w6/ext-http"
  url "https://pecl.php.net/get/pecl_http-3.3.0.tgz"
  sha256 "9194524be3997328b6788ef37e37485253e03eadc4bf51abd740358d03d2f536"
  head "https://github.com/m6w6/ext-http.git", branch: "master"
  license "BSD-2-Clause"
  revision 7

  bottle do
    root_url "https://ghcr.io/v2/shivammathur/extensions"
    manifest_sha256 "322528275c8cbd7dcb05cef6d6dfc0e1dab5099256d6af681162d94c4186b41e"
    sha256 cellar: :any, arm64_golden_gate: "9cc789efe9723e36e5f5a94f65ecdf96449a9d7842dac369abf6f111d5b027bb"
    sha256 cellar: :any, arm64_tahoe:       "c49fa7901663e492063ca6d76951320f26d008c69da0f27a62b0c821ca83f6bb"
    sha256 cellar: :any, arm64_sequoia:     "8a1a6ddaac139809b067d1bdf09bcfc596ca5c7feaff0685167e12aab26421bb"
    sha256 cellar: :any, arm64_linux:       "f209610428b2d189c533034ddfae81a086a754294fbf4c4eb6b6f9119e48b0e9"
    sha256 cellar: :any, x86_64_linux:      "f806cecd305429d17c4e614602e30387591f0cc650ea64ed419171581104d2ef"
  end

  depends_on "brotli"
  depends_on "curl"
  depends_on "icu4c@79"
  depends_on "libevent"
  depends_on "libidn2"
  depends_on "openssl@4"
  depends_on "shivammathur/extensions/propro@7.0"
  depends_on "shivammathur/extensions/raphf@7.0"
  depends_on "zlib"

  priority "30"

  def install
    args = %W[
      --with-http
      --with-http-libicu-dir=#{Utils::Path.formula_opt_prefix("icu4c@79")}
      --with-http-zlib-dir=#{Utils::Path.formula_opt_prefix("zlib")}
    ]
    extra_includes = %W[
      -I#{Utils::Path.formula_opt_include("shivammathur/extensions/propro@7.0")}/php
      -I#{Utils::Path.formula_opt_include("shivammathur/extensions/raphf@7.0")}/php
    ]
    # Work around to support `icu4c` 75, which needs C++17.
    ENV.append "CXX", "-std=c++17"
    ENV.libcxx if ENV.compiler == :clang
    ENV["EXTRA_INCLUDES"] = extra_includes * " "
    Dir.chdir "pecl_http-#{version}"
    inreplace "src/php_http_api.h", "ext/raphf", "ext/raphf@7.0"
    inreplace "src/php_http_api.h", "ext/propro", "ext/propro@7.0"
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
