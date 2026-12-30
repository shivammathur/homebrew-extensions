# typed: true
# frozen_string_literal: true

require File.expand_path("../Abstract/abstract-php-extension", __dir__)

# Class for Mongodb Extension
class MongodbAT84 < AbstractPhpExtension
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
    manifest_sha256 "4132c01578eb65e2fdac3d4d2a2e0e650fe1c380a7242547d1cac7bc53de49ce"
    sha256 cellar: :any, arm64_golden_gate: "8d0855ab23830ff1b095587f8e0b9671bd522e0597319dc22397e63eea26cc44"
    sha256 cellar: :any, arm64_tahoe:       "edcd35188a0faea8578f82bd693fbe0252aa9e151f4f55e9d5230f68535c041b"
    sha256 cellar: :any, arm64_sequoia:     "2c36e62a41f74ae30682c31e17b00e2c38bf0c57cca27d44d210c13f1e4b699a"
    sha256 cellar: :any, arm64_linux:       "ba70ffebc716582f932ada42ec486ed74ffb004a9ba8590efd9293a26c34fb1c"
    sha256 cellar: :any, x86_64_linux:      "560293473afb586622f9a2a51bc3f7314ef2a587c387cf03fbac98e34ccd3d01"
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
