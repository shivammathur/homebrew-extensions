# typed: true
# frozen_string_literal: true

require File.expand_path("../Abstract/abstract-php-extension", __dir__)

# Class for Mongodb Extension
class MongodbAT84 < AbstractPhpExtension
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
    manifest_sha256 "631a65294a63dbf96e5ca2c6208c0fe1d3d0342a1fdeb5070b798caefb885c01"
    sha256 cellar: :any, arm64_golden_gate: "2444ad071f9c2898180126a01e397e9141140fdc94aa980177c180982957c54d"
    sha256 cellar: :any, arm64_tahoe:       "c48f4738a893b4b73e4d393a5182291ff0e897a45bfa1ea1f5e1abd05af94703"
    sha256 cellar: :any, arm64_sequoia:     "bac6a908b339f8ce5bb90ac9df294375d3937c058bfe2968989836bb73b2a410"
    sha256 cellar: :any, arm64_linux:       "a5466d00b4db7a44268432c1cfaa2a054e927d6e649953509e6d46f8e8cf5e77"
    sha256 cellar: :any, x86_64_linux:      "b2b92cfdae45f6e7b4243ea4f40bfccb31402f910333d49b79e8510dea906058"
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
