# typed: true
# frozen_string_literal: true

require File.expand_path("../Abstract/abstract-php-extension", __dir__)

# Class for Mongodb Extension
class MongodbAT80 < AbstractPhpExtension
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
    manifest_sha256 "2f76feb5d67dc038ed82912a8b598aa7703294f22e5ca85304c3ddf2042b54ba"
    sha256 cellar: :any, arm64_golden_gate: "fb6d68154ced5ea14ec9ebf853d1520ac70e6f7008eb7d220b11abf00526a5bb"
    sha256 cellar: :any, arm64_tahoe:       "361f28108c125033ed9fb6b1e253f7fa24d622a919a2e3d7acac0314ef7ee3f5"
    sha256 cellar: :any, arm64_sequoia:     "25bf884db92278b6cf6af80e1eca006cd3cd9a92bfc52543dd6104997d5d66f8"
    sha256 cellar: :any, arm64_linux:       "e09d9833ded6964fec326ee90657c3ca77fe00e5c71f9123599fdf9b60e66219"
    sha256 cellar: :any, x86_64_linux:      "84a1a4eafa9e476fb4ff7f4031736e8db4cd2387df5d3f0cfa64170877202527"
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
