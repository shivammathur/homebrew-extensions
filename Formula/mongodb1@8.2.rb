# typed: true
# frozen_string_literal: true

require File.expand_path("../Abstract/abstract-php-extension", __dir__)

# Class for Mongodb Extension
class Mongodb1AT82 < AbstractPhpExtension
  init
  desc "Mongodb PHP extension"
  homepage "https://github.com/mongodb/mongo-php-driver"
  url "https://pecl.php.net/get/mongodb-1.21.16.tgz"
  sha256 "ba40134364deb6e3b55ec5b0453589d5c6eb31217bb87f33c00380d053aecb2e"
  revision 1
  head "https://github.com/mongodb/mongo-php-driver.git", branch: "v1.21"
  license "Apache-2.0"

  livecheck do
    url "https://pecl.php.net/rest/r/mongodb/allreleases.xml"
    regex(/<v>(1\.\d+\.\d+(?:\.\d+)?)(?=<)/i)
  end

  bottle do
    root_url "https://ghcr.io/v2/shivammathur/extensions"
    manifest_sha256 "52214668fb3aa43d95723033a1e0c156ec943376aac86fa274da3ceab624d347"
    sha256 cellar: :any, arm64_golden_gate: "60645124822995bdd89598462ae7595afd87be754d0b8588817da7867325500a"
    sha256 cellar: :any, arm64_tahoe:       "c7ef0921e500bb1647a810228c99f7a0eeb2a2031a37ea2e1527953a3d6cc1af"
    sha256 cellar: :any, arm64_sequoia:     "00c019a85d0e24b9d56d4d1be960acc62b07395f40719788f58b1f276e50e151"
    sha256 cellar: :any, arm64_linux:       "faa79b3d1fde05859697ed54b71d61d585e27382d6d015a44176ba347f1a90a6"
    sha256 cellar: :any, x86_64_linux:      "483ac3ef8b69addb864fe4b5ae09b9bd0c2a02f893b51f4d4614132c5fc84e6c"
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
    prefix.install "modules/mongodb.so"
    write_config_file
    add_include_files
  end
end
