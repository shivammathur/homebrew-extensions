# typed: true
# frozen_string_literal: true

require File.expand_path("../Abstract/abstract-php-extension", __dir__)

# Class for Mongodb Extension
class MongodbAT70 < AbstractPhpExtension
  init
  desc "Mongodb PHP extension"
  homepage "https://github.com/mongodb/mongo-php-driver"
  url "https://pecl.php.net/get/mongodb-1.9.2.tgz"
  sha256 "95e832c5d48ae6e947bdc79f35a9f8f0bbd518f4aa00f1cef6c9eafbae02187d"
  revision 7
  head "https://github.com/mongodb/mongo-php-driver.git", branch: "v1.9"
  license "Apache-2.0"

  bottle do
    root_url "https://ghcr.io/v2/shivammathur/extensions"
    manifest_sha256 "2656367d18a1eea8045c77fe072c47d59f670a5c92ab16081b543e8434570e45"
    sha256 cellar: :any, arm64_golden_gate: "3609f52ec1336644258aa487912c106d362049b3f2a1320d71ab4082080afc09"
    sha256 cellar: :any, arm64_tahoe:       "ab8bbd6315b533573190702a02023750b5adc5529d0cdab520b9964ef2d46a2d"
    sha256 cellar: :any, arm64_sequoia:     "19e6ca0d6131e3d3b274d7512e64bca68d53ae497957d25b54e449790f6cb635"
    sha256 cellar: :any, arm64_linux:       "aa1d371b0a6759a423ce72a428e1e0fedb4d6011e4f8f15bce759df04a7fa742"
    sha256 cellar: :any, x86_64_linux:      "9697cb120ea099bbe48866def0f7bf5fddb2741dc8b969b2e1c8194c28058213"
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
