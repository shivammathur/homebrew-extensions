# typed: true
# frozen_string_literal: true

require File.expand_path("../Abstract/abstract-php-extension", __dir__)

# Class for Pecl_http Extension
class PeclHttpAT82 < AbstractPhpExtension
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
    manifest_sha256 "e8d226bf66ebb8ce0e38cfd67b6022cbf30bf9271ed38b2dd038fa3f0b0f67f9"
    sha256 cellar: :any, arm64_golden_gate: "d18da38dd5cfe109bfaaa140cdb3483b8a1c9e46489bddef62161f8fd3d0c519"
    sha256 cellar: :any, arm64_tahoe:       "f1eb62b547880652c81c207f44c54c9b2119086162e31f94deba5e945894c88b"
    sha256 cellar: :any, arm64_sequoia:     "ad648449c4fe307f45f000d5898cdf348ffb694b3743ae896fcc7ba63cd0241e"
    sha256 cellar: :any, arm64_linux:       "f3c0638bf53c47dd15a321a0ffd7eb5c8cbbc9ef188bb65aceb9e96cc8224154"
    sha256 cellar: :any, x86_64_linux:      "e2f90d2b45300a8b1274a6d51f5d9e99fe9abcc3797a5d97e004755ebc254a24"
  end

  depends_on "brotli"
  depends_on "curl"
  depends_on "icu4c@79"
  depends_on "libevent"
  depends_on "libidn2"
  depends_on "openssl@4"
  depends_on "shivammathur/extensions/raphf@8.2"
  depends_on "zlib"

  priority "30"

  def install
    args = %W[
      --with-http
      --with-http-libicu-dir=#{Utils::Path.formula_opt_prefix("icu4c@79")}
      --with-http-zlib-dir=#{Utils::Path.formula_opt_prefix("zlib")}
    ]
    extra_includes = %W[
      -I#{Utils::Path.formula_opt_include("shivammathur/extensions/raphf@8.2")}/php
    ]
    # Work around to support `icu4c` 75, which needs C++17.
    ENV.append "CXX", "-std=c++17"
    ENV.libcxx if ENV.compiler == :clang
    ENV["EXTRA_INCLUDES"] = extra_includes * " "
    Dir.chdir "pecl_http-#{version}"
    inreplace "src/php_http_api.h", "ext/raphf", "ext/raphf@8.2"
    patch_spl_symbols
    safe_phpize
    system "./configure", "--prefix=#{prefix}", phpconfig, *args
    system "make"
    prefix.install "modules/#{extension}.so"
    write_config_file
  end
end
