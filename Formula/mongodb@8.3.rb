# typed: true
# frozen_string_literal: true

require File.expand_path("../Abstract/abstract-php-extension", __dir__)

# Class for Mongodb Extension
class MongodbAT83 < AbstractPhpExtension
  init
  desc "Mongodb PHP extension"
  homepage "https://github.com/mongodb/mongo-php-driver"
  url "https://pecl.php.net/get/mongodb-2.5.10.tgz"
  sha256 "59a303f897de8cd865f0704ae35cc07ea7dec5b7f59cc674e0e4a2ca79cc4e12"
  revision 1
  head "https://github.com/mongodb/mongo-php-driver.git", branch: "v2.x"
  license "Apache-2.0"

  livecheck do
    url "https://pecl.php.net/rest/r/mongodb/allreleases.xml"
    regex(/<v>(\d+\.\d+\.\d+(?:\.\d+)?)(?=<)/i)
  end

  bottle do
    root_url "https://ghcr.io/v2/shivammathur/extensions"
    manifest_sha256 "ebd61347f13b0333d38e99576abe48e7923abc2e9e1c0e48d0fd1af41fcbad0f"
    sha256 cellar: :any, arm64_golden_gate: "36045d413bc23d5ba74114e077fa6fb8ea425554021dc4d89f3fc74f9e7881c4"
    sha256 cellar: :any, arm64_tahoe:       "19e210a31ff5d6a5b9e12746a50f39b7bb6d9aa271558719e84040c12c864d44"
    sha256 cellar: :any, arm64_sequoia:     "d15ea393ed65ba45dd68738c7d64ab3e660b6fb7b81b55c4f82bbdb393ce5b29"
    sha256 cellar: :any, arm64_linux:       "bcebb998bc6a6271fa06a655660f9df78a1053adc1783f853c5d29227c29f96b"
    sha256 cellar: :any, x86_64_linux:      "4999a9137e7272912dbba7eabab2a0c7a068f6d663185d162b9e3b313b27146f"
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
