# typed: true
# frozen_string_literal: true

require File.expand_path("../Abstract/abstract-php-extension", __dir__)

# Class for Couchbase Extension
class CouchbaseAT81 < AbstractPhpExtension
  init
  desc "Couchbase PHP extension"
  homepage "https://github.com/couchbase/couchbase-php-client"
  url "https://pecl.php.net/get/couchbase-4.6.0.tgz"
  sha256 "75c692523b31201e4c6ebb753229f7b5b465eb87e42e2573e573b11225d9e2e4"
  revision 1
  head "https://github.com/couchbase/couchbase-php-client.git", branch: "main"
  license "Apache-2.0"

  livecheck do
    url "https://pecl.php.net/rest/r/couchbase/allreleases.xml"
    regex(/<v>(\d+\.\d+\.\d+(?:\.\d+)?)(?=<)/i)
  end

  bottle do
    root_url "https://ghcr.io/v2/shivammathur/extensions"
    manifest_sha256 "084eeef3391aa5f752597061dac7ed56d39315746983e2df3a3238b94e6da090"
    sha256 cellar: :any, arm64_golden_gate: "0d3b6a83cdbc560ab62024e0a838cba2586035ff0d0d3592bc8f399a15048c04"
    sha256 cellar: :any, arm64_tahoe:       "403d0dfd41ee7db5802db20ade1bb69451258cb9dc36cb30a5630b55d14bba84"
    sha256 cellar: :any, arm64_sequoia:     "a1fa239e6eacebc6941fdec60c4ef16760bf44c1a3244f8d8f0006797a2e41d2"
    sha256 cellar: :any, arm64_linux:       "bc9e7a603c308eb633e20a550961ccb4cca12d2510f9976d7974324d7fe15ae4"
    sha256 cellar: :any, x86_64_linux:      "b7a4bd8eabd1bafe1b4f58c6c387f78be2d8434c9c4af48facfd3c309f4e7ed6"
  end

  depends_on "cmake" => :build
  depends_on "openssl@4"
  depends_on "zlib"

  on_linux do
    depends_on "gcc" # C++17
  end

  fails_with gcc: "7"

  def install
    ENV["OPENSSL_ROOT_DIR"] = Utils::Path.formula_opt_prefix("openssl@4").to_s
    Dir.chdir "couchbase-#{version}"
    safe_phpize
    inreplace "configure",
              "EXTENSION_DIR=`$PHP_CONFIG --extension-dir 2>/dev/null`",
              "EXTENSION_DIR=#{prefix}"
    inreplace "Makefile.frag",
              '-DCMAKE_C_COMPILER="$(CC_PATH)"',
              '-DCMAKE_C_COMPILER="$(CC_PATH)" -DCMAKE_POLICY_VERSION_MINIMUM=3.5'
    system "./configure", "--prefix=#{prefix}", phpconfig, "--enable-couchbase"
    system "make"
    system "make", "phpincludedir=#{include}/php", "install"
    write_config_file
  end
end
