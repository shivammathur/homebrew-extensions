# typed: true
# frozen_string_literal: true

require File.expand_path("../Abstract/abstract-php-extension", __dir__)

# Class for Mongodb Extension
class Mongodb1AT85 < AbstractPhpExtension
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
    manifest_sha256 "3476c1891e2d7fc19dbf8adc1ca33c0fef45443ccf516ad83cfc2e12b303cf09"
    sha256 cellar: :any, arm64_golden_gate: "3b35ff9d21cd873582a94d3617601686fe5d0f1c6bc0c53bbc756e4ae3b6f562"
    sha256 cellar: :any, arm64_tahoe:       "9a9376faca773b78340430abdee5c102ba9b130ee79b4ccee4610c0b4f772630"
    sha256 cellar: :any, arm64_sequoia:     "55051e9dec0188d8423bc7f8ab61e5d8a02de0c84ca7f8938c4dd3d9e62a5688"
    sha256 cellar: :any, arm64_linux:       "6cd1e3fbf1448fa8ef0e17c8994de6d1fbfed768a2b25e1eb93591a66d35c335"
    sha256 cellar: :any, x86_64_linux:      "4eec26bd87721864541d1be45f4328d0f8e785acff53bc4f5df202ffefe32811"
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
