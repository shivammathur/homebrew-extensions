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
    regex(/<v>(\d+\.\d+\.\d+(?:\.\d+)?)(?=<)/i)
  end

  bottle do
    root_url "https://ghcr.io/v2/shivammathur/extensions"
    manifest_sha256 "f48cbc037cba5c3d3e0d3514230143dd38a24342de0fee7ca0ac715f0055d07f"
    sha256 cellar: :any, arm64_golden_gate: "d52b205169a6a31998e7b4a6c0e7f9484beb152062490cfc01a76fa48938345c"
    sha256 cellar: :any, arm64_tahoe:       "b767a83eac18e70a1311dc9b185b1b090bcb1871b8262036e94f034d6bb3c20e"
    sha256 cellar: :any, arm64_sequoia:     "e8f8a5113518af49296a5bf8cdb3d810c4407b63f26a76f3a10b1f9a706bda9f"
    sha256 cellar: :any, arm64_linux:       "b8e0d01d055dfc41f42e0f973649ba740a9c60e609f5e9dffb4448f24d9ff512"
    sha256 cellar: :any, x86_64_linux:      "20b33e4d1d6560514ce365c47771a68676a827fa6cf89b6ae93d795cf85e47b7"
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
