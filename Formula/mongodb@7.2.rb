# typed: true
# frozen_string_literal: true

require File.expand_path("../Abstract/abstract-php-extension", __dir__)

# Class for Mongodb Extension
class MongodbAT72 < AbstractPhpExtension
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
    manifest_sha256 "8836ba693b578d56c3d1a70827a2169a5effade6d87063b9b34b1f3d50833d5c"
    sha256 cellar: :any, arm64_golden_gate: "24ba0b116cd75da7dc3af0c5b1afda93dd67597c606f21cad2b3cd34fab67bcd"
    sha256 cellar: :any, arm64_tahoe:       "b5a3fd8b1c64843a1e8bb82856f7b633913984d6a87b7dca5f2d59af24ce58d8"
    sha256 cellar: :any, arm64_sequoia:     "0a9afe2d277a466e9a2093a7b58471e7b0e8d054ddc5e53a3786223c4c23df36"
    sha256 cellar: :any, arm64_linux:       "be3234632cc4536d8a4d4d22ff9c814af86b9156671405abf785b7be42f47628"
    sha256 cellar: :any, x86_64_linux:      "a331aab76ab3368a205dd85b1f5ddffa841240543e802a2b54b78b47d79ebace"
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
