# typed: true
# frozen_string_literal: true

require File.expand_path("../Abstract/abstract-php-extension", __dir__)

# Class for Couchbase Extension
class CouchbaseAT83 < AbstractPhpExtension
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
    manifest_sha256 "6e530bed7a1d0128f746a34c994b52d12f6fab7fcf5c6a0f71b2e5de565f787d"
    sha256 cellar: :any, arm64_golden_gate: "7988a4401852730e9020cb94226f3034ded479e6731144b7696c7de30ad42803"
    sha256 cellar: :any, arm64_tahoe:       "d4c638ca19853325708d2a53888c963fd90ae509464968ada713bc764d22a9e6"
    sha256 cellar: :any, arm64_sequoia:     "a226079470726f72d5ffad3b51a5f70397e3cdc514e5719ddbac87cbfc20da23"
    sha256 cellar: :any, arm64_linux:       "9da72ae4cc04f19c9dcd07fcfdd65ab7f3716315b06bc992f445942c076bd8b5"
    sha256 cellar: :any, x86_64_linux:      "75d284e65f908251cb21ad8ab69eb98ae5cecc737b62a814e19f24fc939c2e2b"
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
