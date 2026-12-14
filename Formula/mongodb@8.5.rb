# typed: true
# frozen_string_literal: true

require File.expand_path("../Abstract/abstract-php-extension", __dir__)

# Class for Mongodb Extension
class MongodbAT85 < AbstractPhpExtension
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
    regex(/<v>(\d+\.\d+\.\d+(?:\.\d+)?)(?=<)/i)
  end

  bottle do
    root_url "https://ghcr.io/v2/shivammathur/extensions"
    manifest_sha256 "0d5d6b1ac0970dfc7959a76eeaf7e54640bebb8a9707c7a631329237a9c90b7e"
    sha256 cellar: :any, arm64_golden_gate: "33eae1e21d13233f109a1e6bad46b7a6267ddce1bb025a9ede00755a5ffbc692"
    sha256 cellar: :any, arm64_tahoe:       "89588740b982749a8bc9a9d9bf038ff838073f4f658d7485c182d05185c70d69"
    sha256 cellar: :any, arm64_sequoia:     "69d2d02759df83754f4ad938b16056cf2498219b879c3333ee3245edc5403550"
    sha256 cellar: :any, arm64_linux:       "118ea99e4c55defae86caf51fa8e6d0a4de194d5e54a97f02f416c7879286eec"
    sha256 cellar: :any, x86_64_linux:      "96943def788f065383abfa211d87ba9ef43c0ea2020c88daf880777d86d6e57c"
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
