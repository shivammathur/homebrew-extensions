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
  revision 2
  head "https://github.com/mongodb/mongo-php-driver.git", branch: "v1.21"
  license "Apache-2.0"

  livecheck do
    url "https://pecl.php.net/rest/r/mongodb/allreleases.xml"
    regex(/<v>(1\.\d+\.\d+(?:\.\d+)?)(?=<)/i)
  end

  bottle do
    root_url "https://ghcr.io/v2/shivammathur/extensions"
    manifest_sha256 "788aa53c51353aff390fd26d68b61570ff8e969eaa727333fa08a84c67748683"
    sha256 cellar: :any, arm64_golden_gate: "3159fcb78081b940424991352e8b2cfe44f68195161efda9ea092d0ca6b4b24a"
    sha256 cellar: :any, arm64_tahoe:       "8f6ca3522fd49c792e87653d66abf0f88f411413108da99ecbf3070c14f4cab4"
    sha256 cellar: :any, arm64_sequoia:     "7a4345f59dd57771e065b06bfdea6ce30828d368fefa5627f9296ab08d5de4d4"
    sha256 cellar: :any, arm64_linux:       "d24df98e2ba8c87aacd75c9c4bc942c9ce694c31edd8bc5cfceb3992589faf64"
    sha256 cellar: :any, x86_64_linux:      "2d2b82d308084a2cffaa9c1676fa9283707a53462cc2b6044ba2a93b9c6d6c0c"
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
