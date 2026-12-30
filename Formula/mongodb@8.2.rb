# typed: true
# frozen_string_literal: true

require File.expand_path("../Abstract/abstract-php-extension", __dir__)

# Class for Mongodb Extension
class MongodbAT82 < AbstractPhpExtension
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
    manifest_sha256 "143944164cd496943da0380d44434adc9db6a55332cc0c168cb1ccec2da3850e"
    sha256 cellar: :any, arm64_golden_gate: "df2952abb4ec074bef23b4bbe8a4d0ee04177c7dfeef55945cb03c966254b2c4"
    sha256 cellar: :any, arm64_tahoe:       "c593f5c62b2c8665805c32c107b6f6e5bb624553b8b86671f90abfef506811bf"
    sha256 cellar: :any, arm64_sequoia:     "473a4b7e105b00d877bfce82f1c839137d1fcd5b849f1056d4cb514c82556f22"
    sha256 cellar: :any, arm64_linux:       "cf9fcb8b92b74fa92354564556e0ee92ef3149aee0f2594682d36491c8f83033"
    sha256 cellar: :any, x86_64_linux:      "9a1317de2ab1c56c44432cd3c06f51d5946c5c679543cedfabbe9e37f3db670d"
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
