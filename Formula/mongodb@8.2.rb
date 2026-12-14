# typed: true
# frozen_string_literal: true

require File.expand_path("../Abstract/abstract-php-extension", __dir__)

# Class for Mongodb Extension
class MongodbAT82 < AbstractPhpExtension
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
    manifest_sha256 "0bdc43b206b9c317b9afd042c7234a1899b04f7b6138bb738098a59e7a5e88d3"
    sha256 cellar: :any, arm64_golden_gate: "22ed14557473fe2da8956db92c69c9a8ecb7164b6c8297255f0e46da3aff2ea7"
    sha256 cellar: :any, arm64_tahoe:       "5705106385543a60b1592e1a2ba381787f7d8bda2a105b055b19bf9056875542"
    sha256 cellar: :any, arm64_sequoia:     "147f88d5c6020bfdb26b5e7aecfd25668f25f19fdce88fb8c4e133dc7d8a7e9e"
    sha256 cellar: :any, arm64_linux:       "58a75c86982c071191ee1a8dfc706900b44e4fa05ba83ba5aec51f393ca20a2a"
    sha256 cellar: :any, x86_64_linux:      "d1eef2613823da6fd65cb20352b0c11b19f8355af9dd451c6729d67d2024f20c"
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
