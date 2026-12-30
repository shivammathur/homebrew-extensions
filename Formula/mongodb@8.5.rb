# typed: true
# frozen_string_literal: true

require File.expand_path("../Abstract/abstract-php-extension", __dir__)

# Class for Mongodb Extension
class MongodbAT85 < AbstractPhpExtension
  init
  desc "Mongodb PHP extension"
  homepage "https://github.com/mongodb/mongo-php-driver"
  url "https://pecl.php.net/get/mongodb-2.6.0.tgz"
  sha256 "9b7bf8089d09014c4a4b25151424f7304a28e4f90975da54d8d1f63cd2653d29"
  revision 1
  head "https://github.com/mongodb/mongo-php-driver.git", branch: "v2.x"
  license "Apache-2.0"

  livecheck do
    url "https://pecl.php.net/rest/r/mongodb/allreleases.xml"
    regex(/<v>(\d+\.\d+\.\d+(?:\.\d+)?)(?=<)/i)
  end

  bottle do
    root_url "https://ghcr.io/v2/shivammathur/extensions"
    manifest_sha256 "e7fff553f09073c62c64b0bf22a4a31457ac33f32cb9d900353f0d57a204bf7b"
    sha256 cellar: :any, arm64_golden_gate: "d7b98a9feffc9780172034b72765098daaca16a122e10e1d558892b90dca0b3e"
    sha256 cellar: :any, arm64_tahoe:       "09e2d8ac80683e905f7b73a48343bd63c3ad6259af8abd4c81c0786307c41a80"
    sha256 cellar: :any, arm64_sequoia:     "1a6d376d2073cd9d6ba6fbda73e2da4d3e36f4a0955026c9c2e6f27c24f6076e"
    sha256 cellar: :any, arm64_linux:       "3fec6f03746313fe95e0c43595c3f17c0d1370c163b08a24fb36b8a871f7364b"
    sha256 cellar: :any, x86_64_linux:      "d63b1940c013875e10e1ed404cb35f9f4b08289953107d4a7964e99956d4a745"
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
