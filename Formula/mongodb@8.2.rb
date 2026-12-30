# typed: true
# frozen_string_literal: true

require File.expand_path("../Abstract/abstract-php-extension", __dir__)

# Class for Mongodb Extension
class MongodbAT82 < AbstractPhpExtension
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
    manifest_sha256 "81a377b1c301b04bc1b7cb02d1b1a4b324e673032e5fe5f0a8fc2ad2994687fa"
    sha256 cellar: :any, arm64_golden_gate: "aefab06bd2f81c6e600b28de40e6dfb1e5c1a1d3167b406a1a5be02204fe6e7b"
    sha256 cellar: :any, arm64_tahoe:       "42ee22334814c7f36744ec8f44269d423d3ab1e761b7539b733ed1c20d68fe26"
    sha256 cellar: :any, arm64_sequoia:     "c90bea348cfcac1557f27ee36a9b0d5de63e0d36a78941e46f5228a12e6a73c9"
    sha256 cellar: :any, arm64_linux:       "7989a7e70381f4fcb56bbbca474337e3de8472034a8e957afbc4915136cd1159"
    sha256 cellar: :any, x86_64_linux:      "a3c9ddb0b8836255c943a2d4e1d30797f1a097f4be22a1356091f4144a2b187f"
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
