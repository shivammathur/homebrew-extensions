# typed: true
# frozen_string_literal: true

require File.expand_path("../Abstract/abstract-php-extension", __dir__)

# Class for Mongodb Extension
class MongodbAT84 < AbstractPhpExtension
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
    manifest_sha256 "e4b0df44a86f897ba536b14738d2084704e9fb876120c52d91a69d3dc2b9a135"
    sha256 cellar: :any, arm64_golden_gate: "30beeb62aebd17e98f74fb2fb238421df63f346a1f154306960a59abfe021a8b"
    sha256 cellar: :any, arm64_tahoe:       "25b18897a5ad2070c8f58f73d55ae3c2f30930985e9e2fd2b4a40ef474f4e43c"
    sha256 cellar: :any, arm64_sequoia:     "a2ef854c7524132524769cc51a97ea7ea0e85e4be3400c8a0b71f6a9ccd8315a"
    sha256 cellar: :any, arm64_linux:       "8d4da1146f50360d9762501323f613a1f5fe2fd164724950478a0a20643d87aa"
    sha256 cellar: :any, x86_64_linux:      "1e2e82e097f97af6fd91c1833af9b392c86e99af85ac9b28cd6ecee5aa74dc0a"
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
