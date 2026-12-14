# typed: true
# frozen_string_literal: true

require File.expand_path("../Abstract/abstract-php-extension", __dir__)

# Class for Mongodb Extension
class MongodbAT71 < AbstractPhpExtension
  init
  desc "Mongodb PHP extension"
  homepage "https://github.com/mongodb/mongo-php-driver"
  url "https://pecl.php.net/get/mongodb-1.11.1.tgz"
  sha256 "838a5050de50d51f959026bd8cec7349d8af37058c0fe07295a0bc960a82d7ef"
  revision 6
  head "https://github.com/mongodb/mongo-php-driver.git", branch: "v1.11"
  license "Apache-2.0"

  bottle do
    root_url "https://ghcr.io/v2/shivammathur/extensions"
    manifest_sha256 "8230ea61bfef94bd32431968e3635f041736da7be4d9f94d6dea04405fb38722"
    sha256 cellar: :any, arm64_golden_gate: "fef82a371c24c0c478468a4db7602cf26af50aa37e0bc670812ef5f9e30fa856"
    sha256 cellar: :any, arm64_tahoe:       "dcebc13e9989e83b54cfcd69dcd5fdd6b000f328600c241584cabb19e8c8a8bd"
    sha256 cellar: :any, arm64_sequoia:     "09fbd401db4150c2837f2aec1e2449bf0949bcefc13ecdd4700e5e717e4bccf7"
    sha256 cellar: :any, arm64_linux:       "038e64d0c2f5827111168eb33269d8c852911f24ac803b339df7a651c11dfc43"
    sha256 cellar: :any, x86_64_linux:      "398707c21933a3d1f5b354be2004b5ffa2bd0af2f53cad0e6ed4b6d99ddbd746"
  end

  depends_on "cyrus-sasl"
  depends_on "icu4c@79"
  depends_on "openssl@4"
  depends_on "snappy"
  depends_on "zstd"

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
