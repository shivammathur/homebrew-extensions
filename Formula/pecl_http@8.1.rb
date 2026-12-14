# typed: true
# frozen_string_literal: true

require File.expand_path("../Abstract/abstract-php-extension", __dir__)

# Class for Pecl_http Extension
class PeclHttpAT81 < AbstractPhpExtension
  init
  desc "Pecl_http PHP extension"
  homepage "https://github.com/m6w6/ext-http"
  url "https://pecl.php.net/get/pecl_http-4.3.1.tgz"
  sha256 "1512dc02fea2356c4df50113e00943b0b7fc99bb22d34d9f624b4662f1dad263"
  revision 4
  head "https://github.com/m6w6/ext-http.git", branch: "master"
  license "BSD-2-Clause"

  livecheck do
    url "https://pecl.php.net/rest/r/pecl_http/allreleases.xml"
    regex(/<v>(\d+\.\d+\.\d+(?:\.\d+)?)(?=<)/i)
  end

  bottle do
    root_url "https://ghcr.io/v2/shivammathur/extensions"
    manifest_sha256 "d41a525a56b34bfc8cf078c4f6cc18c9e74ca014bfe2f0b35c5894dbca1b3114"
    sha256 cellar: :any, arm64_golden_gate: "5505747f4ab542eff4f419ccab151f3546e55e2f3266ee4cb3d23d9f0ac72e5b"
    sha256 cellar: :any, arm64_tahoe:       "560ed7c6621e2adde2ee006ec4c33bc062d0fd45ae1ee2cbb9605ac0312d421a"
    sha256 cellar: :any, arm64_sequoia:     "3b5c2214a2c4362efa80fc76e3044b00efef2f9d3f56b836bd3dbccdcefe5314"
    sha256 cellar: :any, arm64_linux:       "09ff6e9fc4f3d8ffde9c02684826efb94c3ce4a375ac538a937eeff249eb30a1"
    sha256 cellar: :any, x86_64_linux:      "778c1e34d8d6781d88c1ce5fe9c917e18c3ab8ce011e2492f1bb96ec2ced6ec1"
  end

  depends_on "brotli"
  depends_on "curl"
  depends_on "icu4c@79"
  depends_on "libevent"
  depends_on "libidn2"
  depends_on "openssl@4"
  depends_on "shivammathur/extensions/raphf@8.1"
  depends_on "zlib"

  priority "30"

  def install
    args = %W[
      --with-http
      --with-http-libicu-dir=#{Utils::Path.formula_opt_prefix("icu4c@79")}
      --with-http-zlib-dir=#{Utils::Path.formula_opt_prefix("zlib")}
    ]
    extra_includes = %W[
      -I#{Utils::Path.formula_opt_include("shivammathur/extensions/raphf@8.1")}/php
    ]
    # Work around to support `icu4c` 75, which needs C++17.
    ENV.append "CXX", "-std=c++17"
    ENV.libcxx if ENV.compiler == :clang
    ENV["EXTRA_INCLUDES"] = extra_includes * " "
    Dir.chdir "pecl_http-#{version}"
    inreplace "src/php_http_api.h", "ext/raphf", "ext/raphf@8.1"
    patch_spl_symbols
    safe_phpize
    system "./configure", "--prefix=#{prefix}", phpconfig, *args
    system "make"
    prefix.install "modules/#{extension}.so"
    write_config_file
  end
end
