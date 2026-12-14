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
  revision 4
  head "https://github.com/mongodb/mongo-php-driver.git", branch: "v1.20"
  license "Apache-2.0"

  bottle do
    root_url "https://ghcr.io/v2/shivammathur/extensions"
    manifest_sha256 "d467fc00275e7dcaf20ff766b519312bd1240c3512336014e275b86fae7385a5"
    sha256 cellar: :any, arm64_golden_gate: "7778da6e32ddfb7e0cf0649b01dc9e1173912001029e92b2d505300c3d6df3f3"
    sha256 cellar: :any, arm64_tahoe:       "943fd2e1d10b51fd2d10500464094f9f34bea3c44a70f7b5218aed91cf3480ad"
    sha256 cellar: :any, arm64_sequoia:     "4c9c7021a90ac65eda60a5abc0dc4a9ccccdadc47dfb1cea034191595f798761"
    sha256 cellar: :any, arm64_linux:       "eb49b819f3711649a640568281535d880f456e03446a214c2b0c6f4e264cb208"
    sha256 cellar: :any, x86_64_linux:      "6897729c7b0b574382a672fa565e7aba50f93ab702a58be3cdffc75741b123fb"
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
