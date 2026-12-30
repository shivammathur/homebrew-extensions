# typed: true
# frozen_string_literal: true

require File.expand_path("../Abstract/abstract-php-extension", __dir__)

# Class for Mongodb Extension
class MongodbAT83 < AbstractPhpExtension
  init
  desc "Mongodb PHP extension"
  homepage "https://github.com/mongodb/mongo-php-driver"
  url "https://pecl.php.net/get/mongodb-2.6.0.tgz"
  sha256 "9b7bf8089d09014c4a4b25151424f7304a28e4f90975da54d8d1f63cd2653d29"
  revision 1
  head "https://github.com/mongodb/mongo-php-driver.git", branch: "v2.x"
  license "Apache-2.0"

  livecheck do
    url "https://pecl.php.net/rest/r/mongodb/allreleases.xml"
    regex(/<v>(\d+\.\d+\.\d+(?:\.\d+)?)(?=<)/i)
  end

  bottle do
    root_url "https://ghcr.io/v2/shivammathur/extensions"
    manifest_sha256 "6c08291ef72a38f6ef5372127402a8f048249822c4b3d45394ce3e3993975ea1"
    sha256 cellar: :any, arm64_golden_gate: "096c92bf3f92a9b2ac200128c7b314c468b18c3251b8c07fbe1b769e1b93e734"
    sha256 cellar: :any, arm64_tahoe:       "e50a5f7fe57bfcd3f89aba99c8c23b0a706312e4e03be7db43b22d2de9ce4ec3"
    sha256 cellar: :any, arm64_sequoia:     "2569ea0502f724158c502e0043ca55c92240dd075546043e126f84bb344d00ea"
    sha256 cellar: :any, arm64_linux:       "ab2b96dbe4a9ea419aa34d91ba98f8c7ce4af41b219962682c90f1809f45f5f2"
    sha256 cellar: :any, x86_64_linux:      "26c0b02c23b686e451c69f9980a4f4a605481037426514848936f9ac1be21eff"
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
