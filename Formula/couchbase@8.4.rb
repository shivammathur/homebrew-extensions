# typed: true
# frozen_string_literal: true

require File.expand_path("../Abstract/abstract-php-extension", __dir__)

# Class for Couchbase Extension
class CouchbaseAT84 < AbstractPhpExtension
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
    manifest_sha256 "f617fb6843212abd3f0d3a210614ec8c7f320d836759b3a0eb33e0714b55891d"
    sha256 cellar: :any, arm64_golden_gate: "a979eedd0bd47e753ca980440664631960aa6fb8b7e75f42863d22b6810b66cb"
    sha256 cellar: :any, arm64_tahoe:       "d2e6e40b17f7d7e0a8fd04d5f79c20f031f334addfa6ad438ffe854f801e5e73"
    sha256 cellar: :any, arm64_sequoia:     "4ef5c185fd0212135578cd82d3931a07628fb6401f79953b03d65f16cbc04840"
    sha256 cellar: :any, arm64_linux:       "88b72da0879d76cbad214b0a57b0be8a6812fc1132113c3c69d7f0c60ccc443a"
    sha256 cellar: :any, x86_64_linux:      "78330518df2b281e21e7748b4c06aa59845a767997af60f4d3ee96bab7780158"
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
    ENV["CURL_SSL_BACKEND"] = "SecureTransport"
    Dir.chdir "couchbase-#{version}"
    safe_phpize
    inreplace "configure",
              "EXTENSION_DIR=$($PHP_CONFIG --extension-dir 2>/dev/null)",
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
