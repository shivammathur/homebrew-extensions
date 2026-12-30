# typed: true
# frozen_string_literal: true

require File.expand_path("../Abstract/abstract-php-extension", __dir__)

# Class for Mongodb Extension
class Mongodb1AT81 < AbstractPhpExtension
  init
  desc "Mongodb PHP extension"
  homepage "https://github.com/mongodb/mongo-php-driver"
  url "https://pecl.php.net/get/mongodb-1.21.16.tgz"
  sha256 "ba40134364deb6e3b55ec5b0453589d5c6eb31217bb87f33c00380d053aecb2e"
  revision 2
  head "https://github.com/mongodb/mongo-php-driver.git", branch: "v1.21"
  license "Apache-2.0"

  livecheck do
    url "https://pecl.php.net/rest/r/mongodb/allreleases.xml"
    regex(/<v>(1\.\d+\.\d+(?:\.\d+)?)(?=<)/i)
  end

  bottle do
    root_url "https://ghcr.io/v2/shivammathur/extensions"
    manifest_sha256 "0675366cc41b476940a4aeff5d6ac760305ad9c9ea2ade74cb1dabd6ddd58e27"
    sha256 cellar: :any, arm64_golden_gate: "5ef1f4f5e093db8375105c72a92e0ea9ce34502aa68a083d37029cf99a864850"
    sha256 cellar: :any, arm64_tahoe:       "2c13d7f7ca8f00a7dc6af095ca284df078da6d3ac3aa9f4c5c39b20522dd557a"
    sha256 cellar: :any, arm64_sequoia:     "b349a0a2241ae798ddcb0332dc9ae0670fe7850e2561f5134094854cd79f9b8e"
    sha256 cellar: :any, arm64_linux:       "66ef38ff12211171388b88c5cc20f377e46a32af81ced03f5983a7c9e242de13"
    sha256 cellar: :any, x86_64_linux:      "202b1d10ae4fa0f4ceeaba2e798271ea2d71ebad8bb4e27850d55f3c7f6b4a22"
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
