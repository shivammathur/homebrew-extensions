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
  revision 5
  head "https://github.com/mongodb/mongo-php-driver.git", branch: "v1.16"
  license "Apache-2.0"

  bottle do
    root_url "https://ghcr.io/v2/shivammathur/extensions"
    manifest_sha256 "3fabb79f346107a2c00abf67f1d299f5db7d6c17f2d2328360e3564b6ac1653e"
    sha256 cellar: :any, arm64_golden_gate: "2f83eb6b0936702f73ee7eb0ee66cebd49576a984b68d7c7f4d2bb337bc3d13b"
    sha256 cellar: :any, arm64_tahoe:       "bac8e6e72f48c8ef1c1c011f6c467739b20f763dcefae8abcbea678fa5b81220"
    sha256 cellar: :any, arm64_sequoia:     "05b63f4b90de28496ffe9776dc69b7f9bff48972fd39ee964cf3b1a4b400cc29"
    sha256 cellar: :any, arm64_linux:       "6c164b7c366f6994c0eb496a436f1b5b6cb3609028698fc935ae836ef2e41d30"
    sha256 cellar: :any, x86_64_linux:      "9770b29d289b532fedec09e93ae3c444c3e8d925b5df35a75a1b07a41fbc9487"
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
