# typed: true
# frozen_string_literal: true

require File.expand_path("../Abstract/abstract-php-extension", __dir__)

# Class for Mongodb Extension
class Mongodb1AT84 < AbstractPhpExtension
  init
  desc "Mongodb PHP extension"
  homepage "https://github.com/mongodb/mongo-php-driver"
  url "https://pecl.php.net/get/mongodb-1.21.16.tgz"
  sha256 "ba40134364deb6e3b55ec5b0453589d5c6eb31217bb87f33c00380d053aecb2e"
  revision 1
  head "https://github.com/mongodb/mongo-php-driver.git", branch: "v1.21"
  license "Apache-2.0"

  livecheck do
    url "https://pecl.php.net/rest/r/mongodb/allreleases.xml"
    regex(/<v>(1\.\d+\.\d+(?:\.\d+)?)(?=<)/i)
  end

  bottle do
    root_url "https://ghcr.io/v2/shivammathur/extensions"
    manifest_sha256 "7527e5c38e347f5f012eae08f4dc86872c1a050cc9ce3e5c41439c99f3ac3169"
    sha256 cellar: :any, arm64_golden_gate: "f80ef1e36fb7df74dd8effcc87dbb98e6e0597e317e3baa86115e2e5756a9544"
    sha256 cellar: :any, arm64_tahoe:       "8fa2d4aef5fbd9c589ab05659dd207de52befbf2e3abcc89b8af098442bd75ae"
    sha256 cellar: :any, arm64_sequoia:     "8dc82fb5cb9d88847985a8cea41406b8c1b24ccb1e8d8934e1f1274ec84b1330"
    sha256 cellar: :any, arm64_linux:       "2af7ce9f87748d2a15fb9efde9c8a5318936d5f2b3dc0f55f69e34037cacccfe"
    sha256 cellar: :any, x86_64_linux:      "7a5d1062309a5c4853d4c4384e34604824096f27d7e9018abee3e72fee06ab58"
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
    prefix.install "modules/mongodb.so"
    write_config_file
    add_include_files
  end
end
