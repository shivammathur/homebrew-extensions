# typed: true
# frozen_string_literal: true

require File.expand_path("../Abstract/abstract-php-extension", __dir__)

# Class for Couchbase Extension
class CouchbaseAT80 < AbstractPhpExtension
  init
  desc "Couchbase PHP extension"
  homepage "https://github.com/couchbase/couchbase-php-client"
  url "https://pecl.php.net/get/couchbase-4.2.5.tgz"
  sha256 "5b5d830ce2eadb551a251070082b910ccaedd9fab9dc5c554a0bd98b7e50ca5f"
  revision 2
  head "https://github.com/couchbase/couchbase-php-client.git", branch: "main"
  license "Apache-2.0"

  bottle do
    root_url "https://ghcr.io/v2/shivammathur/extensions"
    manifest_sha256 "4ec9a354b7594e7cbae349e3d9d35b697b7e0f66fec8efada5b2683bded08af7"
    sha256 cellar: :any, arm64_golden_gate: "f5f19bb25b325278784fcf9b756db1c6386a3743ffca2bee3b9635827ada956a"
    sha256 cellar: :any, arm64_tahoe:       "87d112e12d9fc65a1535481f92f93261b7adfe660a95d03af44d6dff8a0fd34f"
    sha256 cellar: :any, arm64_sequoia:     "9eaea0f3ee640cb4fc1500a3f70501f3a05d493dda858e4d27470987613fc140"
    sha256 cellar: :any, arm64_linux:       "c34a1c1a7309cb7c015e892ca1ddec3b704d01d1526a3dec4f0b38ca05262436"
    sha256 cellar: :any, x86_64_linux:      "15cf5d5b3cbeb0be8b50d5f8c99e781a795fc618a0bce45c540157f3c7701662"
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
              '-DCMAKE_C_COMPILER="$(CC)"',
              '-DCMAKE_C_COMPILER="$(firstword $(CC))" -DCMAKE_POLICY_VERSION_MINIMUM=3.5'
    inreplace "Makefile.frag", '-DCMAKE_C_FLAGS="$(COMMON_FLAGS)"',
              '-DCMAKE_C_FLAGS="$(filter-out $(firstword $(CC)),$(CC)) $(COMMON_FLAGS)"'
    system "./configure", "--prefix=#{prefix}", phpconfig, "--enable-couchbase"
    system "make"
    system "make", "phpincludedir=#{include}/php", "install"
    write_config_file
  end
end
