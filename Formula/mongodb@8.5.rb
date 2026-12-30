# typed: true
# frozen_string_literal: true

require File.expand_path("../Abstract/abstract-php-extension", __dir__)

# Class for Mongodb Extension
class MongodbAT85 < AbstractPhpExtension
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
    manifest_sha256 "0959aedb62092010d931a8007d7f44c97a03cee3367ed97239cc54ffa47461b8"
    sha256 cellar: :any, arm64_golden_gate: "ebf12297f3afa0de2f0a694726021b35cc7c59d6d7742a30d51304609630d594"
    sha256 cellar: :any, arm64_tahoe:       "f771294b191790606eafc85565e80dc1563c757d63e6da7aa0944341a93c83cb"
    sha256 cellar: :any, arm64_sequoia:     "58dce685c7c3de7c7aefbbb74d7b81eeeec2692d1d826fc288fb88f6e5a1e0eb"
    sha256 cellar: :any, arm64_linux:       "583d62c5e60ddc24f1cd735223796a4d92ff3e1321ca73d5fa9b0ef948b563fe"
    sha256 cellar: :any, x86_64_linux:      "a8b160c8d2e31756ef483ac4c5dd3ec6b112544fdc6641121ffff2f51c030349"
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
