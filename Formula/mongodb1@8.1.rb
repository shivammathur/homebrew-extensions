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
  revision 1
  head "https://github.com/mongodb/mongo-php-driver.git", branch: "v1.21"
  license "Apache-2.0"

  livecheck do
    url "https://pecl.php.net/rest/r/mongodb/allreleases.xml"
    regex(/<v>(1\.\d+\.\d+(?:\.\d+)?)(?=<)/i)
  end

  bottle do
    root_url "https://ghcr.io/v2/shivammathur/extensions"
    manifest_sha256 "fd0f6ef747dda277f96c377a4ccf488535acba531132b05c632925a4a603a1f5"
    sha256 cellar: :any, arm64_golden_gate: "e746f251d36b3ed3616fbb0253deea4dbc3c0174f2e5c6f4d2538c2c8b222867"
    sha256 cellar: :any, arm64_tahoe:       "9ec13c55649ef1e420b6c7cbb85469eedf2f196649b8da0d71a3996fce917378"
    sha256 cellar: :any, arm64_sequoia:     "5ec8421eced51f32ac008afb791c72c70e3894e0f38f80ebfd124c14ce523e61"
    sha256 cellar: :any, arm64_linux:       "76b19339e479be0ca592a85c3e82ec509b738294cca9d17ac72a93234edded16"
    sha256 cellar: :any, x86_64_linux:      "6e6ceda80882fdd0f5efbf91b6b628fbfcab2a80d437454cd639d385a626c3b8"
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
