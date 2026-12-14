# typed: true
# frozen_string_literal: true

require File.expand_path("../Abstract/abstract-php-extension", __dir__)

# Class for Mongodb Extension
class MongodbAT73 < AbstractPhpExtension
  init
  desc "Mongodb PHP extension"
  homepage "https://github.com/mongodb/mongo-php-driver"
  url "https://pecl.php.net/get/mongodb-1.16.2.tgz"
  sha256 "d630cf32a73b6e5e05d2806782d35e06d24b7d5c83cfec08239549e6b6a600b2"
  revision 4
  head "https://github.com/mongodb/mongo-php-driver.git", branch: "v1.16"
  license "Apache-2.0"

  bottle do
    root_url "https://ghcr.io/v2/shivammathur/extensions"
    manifest_sha256 "914eedf45f15c3570295541f741ea2ec7d29e197c15d7cd7f45d819036775bd5"
    sha256 cellar: :any, arm64_golden_gate: "a71093abbfa328158813bfa3e7e06e6de3c7e1bc7f37ac2038b7eb5a3a6ab660"
    sha256 cellar: :any, arm64_tahoe:       "63daf257eb2894e8eae4a39eb2d64a8644051b2350d9b495e80319351aaa15e4"
    sha256 cellar: :any, arm64_sequoia:     "86b17d40afb767fd39b99d4f59fcb7f176ec8a78d1841c942934268cedd54f29"
    sha256 cellar: :any, arm64_linux:       "e217c7492210454ed30b2ba6f1c7eab90420cca70c3b7728161bca976676a506"
    sha256 cellar: :any, x86_64_linux:      "3fb75ef4045a89a2fb9d0300ef393d04c00ee7006b9ec459b8f2f0fe7c6ead79"
  end

  depends_on "cyrus-sasl"
  depends_on "icu4c@79"
  depends_on "openssl@4"
  depends_on "snappy"
  depends_on "zlib"
  depends_on "zstd"

  def install
    # Work around to support `icu4c` 75, which needs C++17.
    ENV.append "CXX", "-std=c++17"
    ENV.libcxx if ENV.compiler == :clang
    Dir.chdir "mongodb-#{version}"
    safe_phpize
    system "./configure", "--prefix=#{prefix}", phpconfig, "--enable-mongodb"
    system "make"
    prefix.install "modules/#{extension}.so"
    write_config_file
    add_include_files
  end
end
