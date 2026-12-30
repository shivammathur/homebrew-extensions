# typed: true
# frozen_string_literal: true

require File.expand_path("../Abstract/abstract-php-extension", __dir__)

# Class for Mongodb Extension
class MongodbAT81 < AbstractPhpExtension
  init
  desc "Mongodb PHP extension"
  homepage "https://github.com/mongodb/mongo-php-driver"
  url "https://pecl.php.net/get/mongodb-2.5.11.tgz"
  sha256 "0c68e831b0a881c9030b606c794ddd89ed1eade5893e8e5822959fbbf89c8d7e"
  revision 1
  head "https://github.com/mongodb/mongo-php-driver.git", branch: "v2.x"
  license "Apache-2.0"

  livecheck do
    url "https://pecl.php.net/rest/r/mongodb/allreleases.xml"
    # MongoDB 2.6.0 and later require PHP 8.2 or newer.
    regex(/<v>(2\.5\.\d+)(?=<)/i)
  end

  bottle do
    root_url "https://ghcr.io/v2/shivammathur/extensions"
    manifest_sha256 "4a7849018a8083edbe206290560e45c13ea31fdf20311d2b5005398bac67f606"
    sha256 cellar: :any, arm64_golden_gate: "0e4aad9d17a1e1a474eeea3f619923b5d01b54d57629842b4ded910cdfa17b09"
    sha256 cellar: :any, arm64_tahoe:       "175ec4383ac770026499f4a5a00708bf9f4b79bbb1dab4b74495f1f284c18023"
    sha256 cellar: :any, arm64_sequoia:     "dfdc5610e84f7f041aa455895f5955d24e7ff60fdca9b6d2cfa54bed3dedcc0f"
    sha256 cellar: :any, arm64_linux:       "e8be64329db2f2b11d5dd08f17ab7cb170b98dea7487395919a2111a4a3ec566"
    sha256 cellar: :any, x86_64_linux:      "215c1d8b26e4af7ffef509f3f52be3a637544bacbceccc70a7c68df8b762b655"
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
