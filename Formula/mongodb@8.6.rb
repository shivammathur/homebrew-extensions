# typed: true
# frozen_string_literal: true

require File.expand_path("../Abstract/abstract-php-extension", __dir__)

# Class for Mongodb Extension
class MongodbAT86 < AbstractPhpExtension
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
    manifest_sha256 "3ce868a950ef73fb9b66e89a8f5976a5c6d355d04aa0bf9e850bb22dd50162ac"
    sha256 cellar: :any, arm64_golden_gate: "9b1265dd1783515f7dbb24a4bcb70452432f52ff17cb0edd3aa815e7be9f2c4a"
    sha256 cellar: :any, arm64_tahoe:       "1407d255c8a6afeecdbc3bf90445141a31dedf523e0f66a226b683be168f54ba"
    sha256 cellar: :any, arm64_sequoia:     "aebe6bbfc6b86a34741056f205758637a29882b6030ba34e0cb7fe3323f7c0ac"
    sha256 cellar: :any, arm64_linux:       "9be2190c0eb5de9c19a1a262fc5a575a651bee9af6f819fe8ee4bcfaad3b8e2c"
    sha256 cellar: :any, x86_64_linux:      "552d97437208377e4b36531882acbd236f1ae43991855c1cd0251801d6e0b96b"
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
