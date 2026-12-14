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
  revision 6
  head "https://github.com/mongodb/mongo-php-driver.git", branch: "v1.9"
  license "Apache-2.0"

  bottle do
    root_url "https://ghcr.io/v2/shivammathur/extensions"
    manifest_sha256 "6999950564ce5bdc516373a5ab2833c9b032f8696168f474cbe37f34fb89c572"
    sha256 cellar: :any, arm64_golden_gate: "1a631d17af836fda7499ddac77ab216a725f46a7de8aff60c92457d68ba94f9e"
    sha256 cellar: :any, arm64_tahoe:       "cbbe6f92f4159cbecc4217fcecf2154301173826ae1b6d556b0eb3d62c58da5c"
    sha256 cellar: :any, arm64_sequoia:     "f6fa4b0adc4be497c3188f88c5581f8debf4917a6f9e188f5f25f73225a381a4"
    sha256 cellar: :any, arm64_linux:       "071e9782b77a1f0ebb9b7684170c1e6873bdf70108aec9cdca6f2f64c94900e8"
    sha256 cellar: :any, x86_64_linux:      "6afa8724c61c1eb090b4ea6b1558534e6ff79bf893a6784c36b3095ebf579683"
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
