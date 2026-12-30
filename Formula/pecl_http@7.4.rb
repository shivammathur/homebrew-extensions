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
  revision 7

  bottle do
    root_url "https://ghcr.io/v2/shivammathur/extensions"
    manifest_sha256 "bb9eff15d0c3e5b21ceaa2e0ea90a4c820c7f7548bd59e1173a23bfcff85bf52"
    sha256 cellar: :any, arm64_golden_gate: "52185bc4408acba7de99f9e768353edf4792f8b3e3b285d9645f799bc98677c3"
    sha256 cellar: :any, arm64_tahoe:       "5bad5339f739b1aced586b4083b934fdce199c8fe0cf46b33584bde8ee63129a"
    sha256 cellar: :any, arm64_sequoia:     "60a8b6716ea1fc63f378d79e3345c69d7cc221877a0ec538683aac1ac81cf3d6"
    sha256 cellar: :any, arm64_linux:       "02d1ed0e893a177b9b8157b2a620d0a2e87b927728760085a9ed8d10d8ae3d74"
    sha256 cellar: :any, x86_64_linux:      "58ffc7eec75649cb88c8574a19459f18733b4200800f45739d6db479c1d8b4d6"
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
