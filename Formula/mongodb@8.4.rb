# typed: true
# frozen_string_literal: true

require File.expand_path("../Abstract/abstract-php-extension", __dir__)

# Class for Mongodb Extension
class MongodbAT84 < AbstractPhpExtension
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
    manifest_sha256 "8a489571fec78cbd62b40493618b07ebd996442f1bf9d6deeac80206bae61650"
    sha256 cellar: :any, arm64_golden_gate: "d4759bcc79d869484998b5209f5c42806171dfcb396cfa13002b83f6ea93ec35"
    sha256 cellar: :any, arm64_tahoe:       "90245aceef7efec27bfaf8a0078004656a7feaa1b00e99631da522db7b9c7e92"
    sha256 cellar: :any, arm64_sequoia:     "dbc90a97ecfe5ca25c961da278dfb0dcd4bedc5616fb321e471eafdd6174a9de"
    sha256 cellar: :any, arm64_linux:       "b1eaab0595631392dfa850f33e77bc2eae3da2f3708e533cfe0888f90e4a2712"
    sha256 cellar: :any, x86_64_linux:      "683e28b07a36931a07ea40677311512a12e72e9fc154ce9011e74307903917a1"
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
