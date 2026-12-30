# typed: true
# frozen_string_literal: true

require File.expand_path("../Abstract/abstract-php-extension", __dir__)

# Class for Pecl_http Extension
class PeclHttpAT80 < AbstractPhpExtension
  init
  desc "Pecl_http PHP extension"
  homepage "https://github.com/m6w6/ext-http"
  url "https://pecl.php.net/get/pecl_http-4.3.1.tgz"
  sha256 "1512dc02fea2356c4df50113e00943b0b7fc99bb22d34d9f624b4662f1dad263"
  revision 5
  head "https://github.com/m6w6/ext-http.git", branch: "master"
  license "BSD-2-Clause"

  livecheck do
    url "https://pecl.php.net/rest/r/pecl_http/allreleases.xml"
    regex(/<v>(\d+\.\d+\.\d+(?:\.\d+)?)(?=<)/i)
  end

  bottle do
    root_url "https://ghcr.io/v2/shivammathur/extensions"
    manifest_sha256 "31daa5a1fd5e536e420562f54b05483bddda5f000dc3bee17f29d9a4d05e22f7"
    sha256 cellar: :any, arm64_golden_gate: "7f7c5f65348d6d09c0b6874fa31bd4e8a2ce0d174b9e42070d97b815173da90d"
    sha256 cellar: :any, arm64_tahoe:       "4f69c0d5637853eac9ab37cf7950095fde08b97892a5108b2d8163b45ffe2c90"
    sha256 cellar: :any, arm64_sequoia:     "2fb60c4e7407d814c79ef7c479428ef4defa2318fb9c1f92ae3c7e3f7f7b8cb1"
    sha256 cellar: :any, arm64_linux:       "b21732dda577208a942ed20ba90d98574598324828e06ab5c59b25b6e01c0fef"
    sha256 cellar: :any, x86_64_linux:      "06189a708b9a6decf4e3cbbeb5ee8ec1a42e524bbf250c4f00b2791acab1b2fa"
  end

  depends_on "brotli"
  depends_on "curl"
  depends_on "icu4c@79"
  depends_on "libevent"
  depends_on "libidn2"
  depends_on "openssl@4"
  depends_on "shivammathur/extensions/raphf@8.0"
  depends_on "zlib"

  priority "30"

  def install
    args = %W[
      --with-http
      --with-http-libicu-dir=#{Utils::Path.formula_opt_prefix("icu4c@79")}
      --with-http-zlib-dir=#{Utils::Path.formula_opt_prefix("zlib")}
    ]
    extra_includes = %W[
      -I#{Utils::Path.formula_opt_include("shivammathur/extensions/raphf@8.0")}/php
    ]
    # Work around to support `icu4c` 75, which needs C++17.
    ENV.append "CXX", "-std=c++17"
    ENV.libcxx if ENV.compiler == :clang
    ENV["EXTRA_INCLUDES"] = extra_includes * " "
    Dir.chdir "pecl_http-#{version}"
    inreplace "src/php_http_api.h", "ext/raphf", "ext/raphf@8.0"
    safe_phpize
    system "./configure", "--prefix=#{prefix}", phpconfig, *args
    system "make"
    prefix.install "modules/#{extension}.so"
    write_config_file
  end
end
