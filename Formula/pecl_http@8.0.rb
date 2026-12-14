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
  revision 4
  head "https://github.com/m6w6/ext-http.git", branch: "master"
  license "BSD-2-Clause"

  livecheck do
    url "https://pecl.php.net/rest/r/pecl_http/allreleases.xml"
    regex(/<v>(\d+\.\d+\.\d+(?:\.\d+)?)(?=<)/i)
  end

  bottle do
    root_url "https://ghcr.io/v2/shivammathur/extensions"
    manifest_sha256 "6517fba42beab8537458f5176484d733b190cafbcb4757dcf5fc60d9a20038cb"
    sha256 cellar: :any, arm64_golden_gate: "d0d35642f8bd739b8672e601859dc7b1206fd19066913f692b10905da178fa85"
    sha256 cellar: :any, arm64_tahoe:       "84f1370a77b2e3583473cc9b3fe4c411c4452ef3e30bc89baf32cea322d8a012"
    sha256 cellar: :any, arm64_sequoia:     "8a0dcf27c9fc8e79bf3ac83331b299217e6faef162eb4e34c1c02fa53467f712"
    sha256 cellar: :any, arm64_linux:       "2ebcdc8b8653583760e19baf359fe4d94e03e67342ca1410bb8503a7844543b8"
    sha256 cellar: :any, x86_64_linux:      "4f853bfa133dd6ca54049ca16ef71618706ced013f8c5fe185b3bb900a17c443"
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
