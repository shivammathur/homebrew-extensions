# typed: true
# frozen_string_literal: true

require File.expand_path("../Abstract/abstract-php-extension", __dir__)

# Class for Mongodb Extension
class MongodbAT56 < AbstractPhpExtension
  init
  desc "Mongodb PHP extension"
  homepage "https://github.com/mongodb/mongo-php-driver"
  url "https://pecl.php.net/get/mongodb-1.7.5.tgz"
  sha256 "e48a07618c0ae8be628299991b5f481861c891a22544a2365a63361cc181c379"
  revision 6
  head "https://github.com/mongodb/mongo-php-driver.git", branch: "v1.7"
  license "Apache-2.0"

  bottle do
    root_url "https://ghcr.io/v2/shivammathur/extensions"
    manifest_sha256 "8ea14c0d1332c66de55f9b5b4a01fcfc7803c578f5be0a7b999ad83fb3b92cc6"
    sha256 cellar: :any, arm64_golden_gate: "b0353a2b137bf6117def485ec9ce16be272c3d59c1c9cd26666f91513a50db71"
    sha256 cellar: :any, arm64_tahoe:       "ebac16323ebd81580e52940fa3a7baacb1fbc5907e60c5e94ab874570a9e8d62"
    sha256 cellar: :any, arm64_sequoia:     "e3260da574688e302185a5e3d65b20fa631889668ee73209200b7375e5095abf"
    sha256 cellar: :any, arm64_linux:       "420d45d67365195efafb21b22c613f97c6cfd95f9bdb8ad93520a4ede2b3da32"
    sha256 cellar: :any, x86_64_linux:      "c61f5b87993091ac1d71a0262f15fc02ce9d377a849ff721c217c935401897a8"
  end

  depends_on "cyrus-sasl"
  depends_on "icu4c@79"
  depends_on "openssl@4"
  depends_on "snappy"

  on_linux do
    depends_on "zlib-ng-compat"
  end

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
