# typed: true
# frozen_string_literal: true

require File.expand_path("../Abstract/abstract-php-extension", __dir__)

# Class for Couchbase Extension
class CouchbaseAT74 < AbstractPhpExtension
  init
  desc "Couchbase PHP extension"
  homepage "https://github.com/couchbase/couchbase-php-client"
  url "https://pecl.php.net/get/couchbase-4.1.4.tgz"
  sha256 "80ba7dbabb7f7a275907507186ecb27b559e64082a22ba1ad39cdd129d383ce5"
  revision 3
  head "https://github.com/couchbase/couchbase-php-client.git", branch: "main"
  license "Apache-2.0"

  bottle do
    root_url "https://ghcr.io/v2/shivammathur/extensions"
    manifest_sha256 "9d0e32774e467385e2539b8976b3d9a7b6befb11f53a4429ec6480cb3b34806a"
    sha256 arm64_golden_gate: "10fbef7889a37e16c8aa91b967309bfa8b77401d09bc6f9326791a11c40aabbd"
    sha256 arm64_tahoe:       "36c3187d50a84f2f820de9d54fdf364efe2f82ca3ae40db1dccb15f50d8dc946"
    sha256 arm64_sequoia:     "5938f53cc1a613fb651822ef637e9d4ca323e6b0fec0ba0959ac4c58a6dd795b"
    sha256 arm64_linux:       "f6ea7f04b4b75358dd2f0dfd3a6172d4b7386fc113278b9cbbc97895506ce6ff"
    sha256 x86_64_linux:      "fa5458eab498ba38a2c0a13f55a1f6d746f6a48c2c10ab263d0fefe4e85524d6"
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
    on_macos do
      ENV["CXX"] = "clang++"
      ENV["CXXFLAGS"] = "-std=c++17"
    end
    Dir.chdir "couchbase-#{version}"
    inreplace "src/deps/couchbase-cxx-client/third_party/asio/asio/include/asio/ssl/impl/" \
              "rfc2818_verification.ipp" do |s|
      s.gsub!(/\b(domain|ip_address|common_name)->data\b/, 'ASN1_STRING_get0_data(\1)')
      s.gsub!(/\b(domain|ip_address|common_name)->length\b/, 'ASN1_STRING_length(\1)')
      s.gsub!(/\b(domain|ip_address|common_name)->type\b/, 'ASN1_STRING_type(\1)')
      s.gsub!(/\b(X509_NAME|X509_NAME_ENTRY|ASN1_STRING)\*/, 'const \1*')
    end
    inreplace "config.m4",
              '-DCMAKE_C_COMPILER="${CC}"',
              '-DCMAKE_C_COMPILER="$(CC)" -DCMAKE_POLICY_VERSION_MINIMUM=3.5'
    safe_phpize
    inreplace "configure",
              "EXTENSION_DIR=`$PHP_CONFIG --extension-dir 2>/dev/null`",
              "EXTENSION_DIR=#{prefix}"
    system "./configure", "--prefix=#{prefix}", phpconfig, "--enable-couchbase"
    system "make"
    system "make", "phpincludedir=#{include}/php", "install"
    write_config_file
  end
end
