# typed: true
# frozen_string_literal: true

require File.expand_path("../Abstract/abstract-php-extension", __dir__)

# Class for Mongodb Extension
class MongodbAT81 < AbstractPhpExtension
  init
  desc "Mongodb PHP extension"
  homepage "https://github.com/mongodb/mongo-php-driver"
  url "https://pecl.php.net/get/mongodb-2.5.11.tgz"
  sha256 "0c68e831b0a881c9030b606c794ddd89ed1eade5893e8e5822959fbbf89c8d7e"
  revision 1
  head "https://github.com/mongodb/mongo-php-driver.git", branch: "v2.x"
  license "Apache-2.0"

  livecheck do
    url "https://pecl.php.net/rest/r/mongodb/allreleases.xml"
    # MongoDB 2.6.0 and later require PHP 8.2 or newer.
    regex(/<v>(2\.5\.\d+)(?=<)/i)
  end

  bottle do
    root_url "https://ghcr.io/v2/shivammathur/extensions"
    manifest_sha256 "91b13136143d357939c852ec4225da7f44beb59a6963657b1d007e44270e49c1"
    sha256 cellar: :any, arm64_golden_gate: "388b8f2500c607395ac3f5e1b9b0f10b9e8d7bca4ffb6213bcacb9fda10dd709"
    sha256 cellar: :any, arm64_tahoe:       "71708c430fc768d13df7b6fc3d4262bb734116912c939cae5d016a73b7f1bbca"
    sha256 cellar: :any, arm64_sequoia:     "44e5c0fd0d24b0217f6876de2d10a40dc9f2a97089e89542235f97e575a5ae65"
    sha256 cellar: :any, arm64_linux:       "adde4f100553f10e1d3d5bca36333d5bba3088bfdeb205cb3d05a23e2eb23971"
    sha256 cellar: :any, x86_64_linux:      "81426aa7cb47aa29decd16ee3bb9e1740fa5c09af306caf458dbf1943d2806cc"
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
