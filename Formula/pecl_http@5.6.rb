# typed: true
# frozen_string_literal: true

require File.expand_path("../Abstract/abstract-php-extension", __dir__)

# Class for Pecl_http Extension
class PeclHttpAT56 < AbstractPhpExtension
  init
  desc "Pecl_http PHP extension"
  homepage "https://github.com/m6w6/ext-http"
  url "https://pecl.php.net/get/pecl_http-2.6.0.tgz"
  sha256 "ddbf3eea3d1c7004a7dd83b5864aee5f87b1b6032bc281c08ccc62f83b9931ed"
  head "https://github.com/m6w6/ext-http.git", branch: "master"
  license "BSD-2-Clause"
  revision 6

  bottle do
    root_url "https://ghcr.io/v2/shivammathur/extensions"
    manifest_sha256 "960f11e59346ece01b5b4f0a26047a1d802ff73076ec800af69724f78bf049dd"
    sha256 cellar: :any, arm64_golden_gate: "39fda07f2267a84c999a66d9118b4d78ec25360a97f120fab6e37d4fd37bc815"
    sha256 cellar: :any, arm64_tahoe:       "0af315b21b7de55e16c0f215139b295900a9a1bdde1c4a0f1ccb9aabbaac37e9"
    sha256 cellar: :any, arm64_sequoia:     "9c3e40fa5331e7bc311c64d53f0740896c7272248ae7f16727505d4871e00728"
    sha256 cellar: :any, arm64_linux:       "795c2f1fba12a73f76d0c99ab0885289ca3aaab4b8d59fb03ef21ffe738bf14f"
    sha256 cellar: :any, x86_64_linux:      "f817d84cf6809e746ac0268c84fe6c0306436e2f64da9a6641b1d1956685aa9b"
  end

  depends_on "brotli"
  depends_on "curl"
  depends_on "icu4c@79"
  depends_on "libevent"
  depends_on "libidn2"
  depends_on "shivammathur/extensions/propro@5.6"
  depends_on "shivammathur/extensions/raphf@5.6"
  depends_on "zlib"

  priority "30"

  def install
    ENV.append "CFLAGS", "-Wno-implicit-function-declaration"
    args = %W[
      --with-http
      --with-http-zlib-dir=#{Utils::Path.formula_opt_prefix("zlib")}
    ]
    extra_includes = %W[
      -I#{Utils::Path.formula_opt_include("shivammathur/extensions/propro@5.6")}/php
      -I#{Utils::Path.formula_opt_include("shivammathur/extensions/raphf@5.6")}/php
    ]
    # Work around to support `icu4c` 75, which needs C++17.
    ENV.append "CXX", "-std=c++17"
    ENV.libcxx if ENV.compiler == :clang
    ENV["EXTRA_INCLUDES"] = extra_includes * " "
    Dir.chdir "pecl_http-#{version}"
    inreplace "src/php_http_api.h", "ext/raphf", "ext/raphf@5.6"
    inreplace "src/php_http_api.h", "ext/propro", "ext/propro@5.6"
    inreplace "config9.m4", "/ext/raphf", "/php/ext/raphf@5.6"
    inreplace "config9.m4", "/ext/propro", "/php/ext/propro@5.6"
    inreplace "config9.m4", "$abs_srcdir", "$abs_srcdir ${HOMEBREW_PREFIX}/include"
    safe_phpize
    system "./configure", "--prefix=#{prefix}", phpconfig, *args
    system "make"
    prefix.install "modules/#{extension}.so"
    write_config_file
  end
end
