# typed: true
# frozen_string_literal: true

require File.expand_path("../Abstract/abstract-php-extension", __dir__)

# Class for Couchbase Extension
class CouchbaseAT85 < AbstractPhpExtension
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
    manifest_sha256 "6ff853281274b2d6ee775412c19ff44cf995095e103fe700d72f8c21fffc8fc7"
    sha256 cellar: :any, arm64_golden_gate: "5845c2f6c708abed4156a87353e01b5775ce31e49f71cf5dbc08ff8e0ce79264"
    sha256 cellar: :any, arm64_tahoe:       "4806a4b71da27241519ffaa7685a3a9741b4b4c1c5d98b89941ef3fe8ea3d171"
    sha256 cellar: :any, arm64_sequoia:     "6b8ab85d13df77c7a47684120b599b63c1251c131ff4b9176ce01c21cbc07fb3"
    sha256 cellar: :any, arm64_linux:       "523df39238d1083ba6311d01fda18045cb9a554b4eb602cac2344e5285f4b66e"
    sha256 cellar: :any, x86_64_linux:      "5b42f457ca99cb00658325b05496e1249980a1b42eecdbbb63606aa0d4d6889f"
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
