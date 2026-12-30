# typed: true
# frozen_string_literal: true

require File.expand_path("../Abstract/abstract-php-extension", __dir__)

# Class for Pecl_http Extension
class PeclHttpAT83 < AbstractPhpExtension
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
    manifest_sha256 "7467b149fd6e2fe056c7b85e8917c1740d8921356c546dc8c48e2fba417958cf"
    sha256 cellar: :any, arm64_golden_gate: "d6c4540b7d1f3c8afb98ec20cd1fa9691b731206b7d7265a9b2d9fbb5f41f976"
    sha256 cellar: :any, arm64_tahoe:       "2efdceb2997b8f59d4de346843a2e31b8fe294ec82fc1de108aa5be3c29f8114"
    sha256 cellar: :any, arm64_sequoia:     "d45da07ecda3a5c31817fbefcf80e47d4ee56cb3dc56a26bf6dcd7f2bd64f330"
    sha256 cellar: :any, arm64_linux:       "9e7ace33f5a6247d75ca97858652e3a3e0912d0cf17aadf689411f2bd7a5afb9"
    sha256 cellar: :any, x86_64_linux:      "0490a9ff6ff8bc4dfd46be0162a4e02167f84d89301dff35b94835ef0e2d9c85"
  end

  depends_on "brotli"
  depends_on "curl"
  depends_on "icu4c@79"
  depends_on "libevent"
  depends_on "libidn2"
  depends_on "openssl@4"
  depends_on "shivammathur/extensions/raphf@8.3"
  depends_on "zlib"

  priority "30"

  def install
    args = %W[
      --with-http
      --with-http-libicu-dir=#{Utils::Path.formula_opt_prefix("icu4c@79")}
      --with-http-zlib-dir=#{Utils::Path.formula_opt_prefix("zlib")}
    ]
    extra_includes = %W[
      -I#{Utils::Path.formula_opt_include("shivammathur/extensions/raphf@8.3")}/php
    ]
    # Work around to support `icu4c` 75, which needs C++17.
    ENV.append "CXX", "-std=c++17"
    ENV.libcxx if ENV.compiler == :clang
    ENV["EXTRA_INCLUDES"] = extra_includes * " "
    Dir.chdir "pecl_http-#{version}"
    inreplace "src/php_http_api.h", "ext/raphf", "ext/raphf@8.3"
    patch_spl_symbols
    safe_phpize
    system "./configure", "--prefix=#{prefix}", phpconfig, *args
    system "make"
    prefix.install "modules/#{extension}.so"
    write_config_file
  end
end
