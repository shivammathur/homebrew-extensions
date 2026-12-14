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
    manifest_sha256 "561b083aed4cb828c1753779bde756bd08817e173d65017dd79b64d51bb0be09"
    sha256 cellar: :any, arm64_golden_gate: "6dbf66891eeada782ee65bc695b89f85e4dc40f9d9b0276e0eaf1718453ed129"
    sha256 cellar: :any, arm64_tahoe:       "bb21d5af7cc60d0f1a2b1eaca6b2e561629689024e44f2094ed576750111a26b"
    sha256 cellar: :any, arm64_sequoia:     "d12a97f62f589f9873b5a3a4ea96aacb6c2d3e5a2d2fb8f4652b665a711f1749"
    sha256 cellar: :any, arm64_linux:       "cf0814ef3de1c398017b5cf8fa4c20afd52a7820c56d5e9a92afd63769467c9a"
    sha256 cellar: :any, x86_64_linux:      "ed54efa2c60ae275eba5d504df51f08252fec4102bb428edb784806fabbd5b68"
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
