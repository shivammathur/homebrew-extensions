# typed: true
# frozen_string_literal: true

require File.expand_path("../Abstract/abstract-php-extension", __dir__)

# Class for Mongodb Extension
class Mongodb1AT83 < AbstractPhpExtension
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
    manifest_sha256 "1deb7891240470651fdb10bdfd06a694c75df3b22a89dddf9490591b170b3148"
    sha256 cellar: :any, arm64_golden_gate: "4c245335ce13a010ee45a27c5616e2e575317ffeae791e7dea0823ad482eb1de"
    sha256 cellar: :any, arm64_tahoe:       "f2b2dd48db7f2d50d307655f10c83ea4596a4b6f2a3420eb240da91db06eb81a"
    sha256 cellar: :any, arm64_sequoia:     "d25e682a17ecb30443ea1cb163f8cbe6ad9d9dc0742abcd490c4e0ccfef44d64"
    sha256 cellar: :any, arm64_linux:       "cc3ce6ecf2d1dd5f9fbfb3a66d4ec508c79137f904db4b56c1a3756344e914dc"
    sha256 cellar: :any, x86_64_linux:      "3c23feb0c1d2e348959ce44dd528f904f10d1d9fdc4e060b064f347d9c6ef7ba"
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
