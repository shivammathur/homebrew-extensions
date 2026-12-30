# typed: true
# frozen_string_literal: true

require File.expand_path("../Abstract/abstract-php-extension", __dir__)

# Class for Couchbase Extension
class CouchbaseAT82 < AbstractPhpExtension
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
    manifest_sha256 "7f208c4cc4dac6c587dc58d294439d2e2e9375c2c073b9af3498bc9eacd891f2"
    sha256 cellar: :any, arm64_golden_gate: "bea7995a3e29c995f9c55fcfaeb69a33dc95c37c6c6444b007fbb77c1581daed"
    sha256 cellar: :any, arm64_tahoe:       "9be8e052e2bcf7baaead788c932de8396913e1927e8a5a73e7d442c501846c38"
    sha256 cellar: :any, arm64_sequoia:     "736234130d5f34b08177ef55da34c8d459c8b4be661072b25e2c590f273ce733"
    sha256 cellar: :any, arm64_linux:       "52bdc286bb376a93cacb36b841b96d402c4401ef7527dfb4a77935bf7acca291"
    sha256 cellar: :any, x86_64_linux:      "4b94e299e8a96cae1967adccdd2ab972bca969b7ff3cc17e26c61dc95182fdfe"
  end

  depends_on "cmake" => :build
  depends_on "openssl@4"
  depends_on "zlib"

  on_linux do
    depends_on "gcc" # C++17
  end

  fails_with gcc: "7"

  def install
    ENV["OPENSSL_ROOT_DIR"] = formula_opt_prefix("openssl@4").to_s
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
