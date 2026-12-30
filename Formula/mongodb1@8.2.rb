# typed: true
# frozen_string_literal: true

require File.expand_path("../Abstract/abstract-php-extension", __dir__)

# Class for Mongodb Extension
class Mongodb1AT82 < AbstractPhpExtension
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
    manifest_sha256 "6ff74c75d488e04e28a0728c81c89293d70282da3ce9803631793bad4340eee7"
    sha256 cellar: :any, arm64_golden_gate: "e9e04c42a9619ebefd5bd7f168d21d7bb59cd2c59ece5d85559edb90de71a9d8"
    sha256 cellar: :any, arm64_tahoe:       "3a3b2dd1bdff743d786e62ced0f9f93693d64cdc25bed937ed2d59f646f5b989"
    sha256 cellar: :any, arm64_sequoia:     "de4b3aa72d793a8e8c544d75e93d265456f15b85412174596076cbac71c9d3a7"
    sha256 cellar: :any, arm64_linux:       "6a0e2297d9c0608e4a5c34a53ae8a35bcb7e0d8f5ae96482ddc08735198fbad1"
    sha256 cellar: :any, x86_64_linux:      "23a771114f3bea1a37cccdd321c8d3cba3ed3167df1c85e0cb55f3cbae0cb9f2"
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
