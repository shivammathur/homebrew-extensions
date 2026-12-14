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
    manifest_sha256 "5e9179d5f0f9e8e2e131afdf681e0434febd4dbe1c9f70297e5685b5f61393fe"
    sha256 cellar: :any, arm64_golden_gate: "77f0d2e56b9c59041271db9a08c969ccdc91c8fea37156ddfba7d085a8fd4184"
    sha256 cellar: :any, arm64_tahoe:       "e53941042428a1eb37d751b485a58a538e5d09df9416ff088a5471cae0cef8db"
    sha256 cellar: :any, arm64_sequoia:     "5fb1f292943a66775f3f807a28a80e4fd08c817e924bed7aa131bac86e437381"
    sha256 cellar: :any, arm64_linux:       "75841e5049726168c5913f42fa9864dd91b84cd4c6b13cd289d5c234eff52478"
    sha256 cellar: :any, x86_64_linux:      "226622ac476550ae4973ab41abbff682879c4adf58e08ea506add3631051f1aa"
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
