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
  revision 1
  head "https://github.com/mongodb/mongo-php-driver.git", branch: "v1.21"
  license "Apache-2.0"

  livecheck do
    url "https://pecl.php.net/rest/r/mongodb/allreleases.xml"
    regex(/<v>(1\.\d+\.\d+(?:\.\d+)?)(?=<)/i)
  end

  bottle do
    root_url "https://ghcr.io/v2/shivammathur/extensions"
    manifest_sha256 "f59a7d738515f2b92e05a2b93b5fe9b281bc33bf543dbbde6c46fe444dd295f0"
    sha256 cellar: :any, arm64_golden_gate: "c8fbc2245cb4c86e3148ff591194ecf87e39d985d4ddd0a596b476fe6ce9d796"
    sha256 cellar: :any, arm64_tahoe:       "f753f7c950ff2557a36cfaa6f1d8b419f354cf088775db4030c2491ccc0c1912"
    sha256 cellar: :any, arm64_sequoia:     "d60e2dfec4bec78d7fbdd6489aa2870bddb018933c1dbea97719d8acc0e63cba"
    sha256 cellar: :any, arm64_linux:       "9c738cbd1bcd1ab00967539e4bddee743c7b2295c7af2d1ab5cc720dc1ebff5c"
    sha256 cellar: :any, x86_64_linux:      "223f78a5939f7d96b1d99c0496d3d2facd4e6ae427cc7ada585e0ec90c96116d"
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
