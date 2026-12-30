# typed: true
# frozen_string_literal: true

require File.expand_path("../Abstract/abstract-php-extension", __dir__)

# Class for Mongodb Extension
class MongodbAT71 < AbstractPhpExtension
  init
  desc "Mongodb PHP extension"
  homepage "https://github.com/mongodb/mongo-php-driver"
  url "https://pecl.php.net/get/mongodb-1.11.1.tgz"
  sha256 "838a5050de50d51f959026bd8cec7349d8af37058c0fe07295a0bc960a82d7ef"
  revision 7
  head "https://github.com/mongodb/mongo-php-driver.git", branch: "v1.11"
  license "Apache-2.0"

  bottle do
    root_url "https://ghcr.io/v2/shivammathur/extensions"
    manifest_sha256 "d6f226aa1eaa0c6a8ff6d209d0ec4b968bfc04d3fcf4e5d9ecfa3a8aad5b0031"
    sha256 cellar: :any, arm64_golden_gate: "6c2b5bb871d6a7a66beb0f689b80d3f0c55238b38fc6c11b2fa7a9b0c7c54588"
    sha256 cellar: :any, arm64_tahoe:       "2e72baea3c775b7cfe9f046356d7fa3c965829e1041c02bd5ab34160fa5e78e4"
    sha256 cellar: :any, arm64_sequoia:     "bd247d43cedebade43b0a06037f6b5b1e503d2554969ba9f46f89b11015bf26e"
    sha256 cellar: :any, arm64_linux:       "8672df8dfd40caab435de804b418f3c3c2e6ba211c16fbb0a419f42c9487f7ee"
    sha256 cellar: :any, x86_64_linux:      "0fd9c84255e32d04dcca6f776952c15d689c486272fc926aec1285d602b2aed5"
  end

  depends_on "cyrus-sasl"
  depends_on "icu4c@79"
  depends_on "openssl@4"
  depends_on "snappy"
  depends_on "zstd"

  on_linux do
    depends_on "zlib-ng-compat"
  end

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
