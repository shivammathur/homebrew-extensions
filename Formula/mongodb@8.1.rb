# typed: true
# frozen_string_literal: true

require File.expand_path("../Abstract/abstract-php-extension", __dir__)

# Class for Mongodb Extension
class MongodbAT81 < AbstractPhpExtension
  init
  desc "Mongodb PHP extension"
  homepage "https://github.com/mongodb/mongo-php-driver"
  url "https://pecl.php.net/get/mongodb-2.5.10.tgz"
  sha256 "59a303f897de8cd865f0704ae35cc07ea7dec5b7f59cc674e0e4a2ca79cc4e12"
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
    manifest_sha256 "af7d22b56d645bd998c6ec7e342a897c8400b9f8ae7751859d9bdd2974cb3e66"
    sha256 cellar: :any, arm64_golden_gate: "bd5d2fa551dc30b4cdfa6d461db9dff65bc029437736fc7f8cf073f0ecea30c7"
    sha256 cellar: :any, arm64_tahoe:       "4ad85fe2a3d7d6a053c76544c67279461296a3c2febbd4f58028ffcca6736c27"
    sha256 cellar: :any, arm64_sequoia:     "c01519c43ea3b124e6a6434e3c5f78566c08186aa00c333235b1947333caaedc"
    sha256 cellar: :any, arm64_linux:       "ac6fb7f141e89c98d55e576b1aa051b86ec1e06632f014c7c9ea21ca2fa33920"
    sha256 cellar: :any, x86_64_linux:      "c834b0aee02de75b064a4813f0772f5f1a29b28a06adb262c7120c9b6dec120e"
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
