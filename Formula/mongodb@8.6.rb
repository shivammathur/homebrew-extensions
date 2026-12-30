# typed: true
# frozen_string_literal: true

require File.expand_path("../Abstract/abstract-php-extension", __dir__)

# Class for Mongodb Extension
class MongodbAT86 < AbstractPhpExtension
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
    manifest_sha256 "e4e77eeaa02f5f98638c9e986e1de4ddfbaf8243a37e49221b5152059a7306d2"
    sha256 cellar: :any, arm64_golden_gate: "cce47277cb05349d28f5ccfda4792170b8b5e11ae2c87b4eea65be3a9df91305"
    sha256 cellar: :any, arm64_tahoe:       "34c000d0c5d6ac9b72cfa62dda02a57b90c16ecb5939637c61478162fbf55364"
    sha256 cellar: :any, arm64_sequoia:     "a6cf81430658ca90fe2dd828ebca980eacae03c728791b15c3c8daa12972168d"
    sha256 cellar: :any, arm64_linux:       "457f379ab10c8240faff5d2f2e68307d6e2cedcfb7cd8f2e726030456bb0fca1"
    sha256 cellar: :any, x86_64_linux:      "4f72b12eb85fcb722c1dae69c3e7151c1f9fba97ae9a2f9ee45873f06c8f8856"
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
    server_api = "src/MongoDB/ServerApi.c"
    if File.read(server_api).include?("ZVAL_IS_NULL") || File.read(server_api).include?("zval_is_true")
      inreplace server_api do |s|
        s.gsub! "ZVAL_IS_NULL", "Z_ISNULL_P" if File.read(server_api).include?("ZVAL_IS_NULL")
        s.gsub! "zval_is_true", "zend_is_true" if File.read(server_api).include?("zval_is_true")
      end
    end
    if File.read("src/MongoDB/Cursor.c").include?("zval_dtor")
      inreplace "src/MongoDB/Cursor.c", "zval_dtor", "zval_ptr_dtor_nogc"
    end
    safe_phpize
    system "./configure", "--prefix=#{prefix}", phpconfig, "--enable-mongodb"
    system "make"
    prefix.install "modules/#{extension}.so"
    write_config_file
    add_include_files
  end
end
