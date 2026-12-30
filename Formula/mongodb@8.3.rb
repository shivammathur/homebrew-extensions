# typed: true
# frozen_string_literal: true

require File.expand_path("../Abstract/abstract-php-extension", __dir__)

# Class for Mongodb Extension
class MongodbAT83 < AbstractPhpExtension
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
    manifest_sha256 "a4dec72b022fbe1a210aae9f37ecfb9288fa8fae8f8efcb5647547c8dfd6285e"
    sha256 cellar: :any, arm64_golden_gate: "8d4c00fb7fdd47a152883f69e94015007c7c9d8f12dd42120a959102eb6f8b24"
    sha256 cellar: :any, arm64_tahoe:       "3943001abea57ac79eb079621d2087951f817342ed08f2a56be7b68aaca18bbf"
    sha256 cellar: :any, arm64_sequoia:     "f395a15839083bd53c1aa0629266b6887dd64ec8ef2cdabd1898af3f1dda5f49"
    sha256 cellar: :any, arm64_linux:       "d40cc9ce7c23c4f28767b3e0101d2d46028adbad3961edd686a8ceb3d2bd9d50"
    sha256 cellar: :any, x86_64_linux:      "7cdb81d90e9a1183fdf0d52d58bb206650f75db2f8a4259c806f423a5d292f4c"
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
