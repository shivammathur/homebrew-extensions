# typed: true
# frozen_string_literal: true

require File.expand_path("../Abstract/abstract-php-extension", __dir__)

# Class for Mongodb Extension
class MongodbAT74 < AbstractPhpExtension
  init
  desc "Mongodb PHP extension"
  homepage "https://github.com/mongodb/mongo-php-driver"
  url "https://pecl.php.net/get/mongodb-1.20.1.tgz"
  sha256 "614e57594918feb621f525e6516d59ce09b78f5172355ba8afb6c2207c1ce900"
  revision 5
  head "https://github.com/mongodb/mongo-php-driver.git", branch: "v1.20"
  license "Apache-2.0"

  bottle do
    root_url "https://ghcr.io/v2/shivammathur/extensions"
    manifest_sha256 "473d083accd955b79a2c6d3c754374ca9398f5664141c0d782106433c2ef7eb9"
    sha256 cellar: :any, arm64_golden_gate: "06b796925f37dd4e3b6893b5dee7a982dfbe3ad1946717c7b8fff7d81dc63c40"
    sha256 cellar: :any, arm64_tahoe:       "4ecf699a88bf4d31677da00b2e314db2e76b162766fb1495d4e89457555c6313"
    sha256 cellar: :any, arm64_sequoia:     "b82ffe7c9fc1d192eae4231a90e83e659b02d09f47ab67cc24d876a04a40f1cc"
    sha256 cellar: :any, arm64_linux:       "6c32c18cfd3f7b33b817f217abc5881b8eaf75b0a57323bfd55dafe909638689"
    sha256 cellar: :any, x86_64_linux:      "d06f62e9969e2cfb383de5d669f29119083702079d47f6b79227c0ce3ce6397c"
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
