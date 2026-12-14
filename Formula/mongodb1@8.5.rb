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
  revision 1
  head "https://github.com/mongodb/mongo-php-driver.git", branch: "v1.21"
  license "Apache-2.0"

  livecheck do
    url "https://pecl.php.net/rest/r/mongodb/allreleases.xml"
    regex(/<v>(1\.\d+\.\d+(?:\.\d+)?)(?=<)/i)
  end

  bottle do
    root_url "https://ghcr.io/v2/shivammathur/extensions"
    manifest_sha256 "306218c843e384eccc6f6504a64aee11140f2fb5c2d643316b18078290fea673"
    sha256 cellar: :any, arm64_golden_gate: "986d2e49f2c0e1ab52c11fe55965cb416b3e5af829ce49c336dbf6c04bebce96"
    sha256 cellar: :any, arm64_tahoe:       "d88c94c030200841479e6bbb7e049f2414f739aa1e419f7b5c0aaff98c39f44f"
    sha256 cellar: :any, arm64_sequoia:     "6ab302fa0e9dee52dad6bcc6f929f9077eb635d68f425b1d90c432ad4b9617e4"
    sha256 cellar: :any, arm64_linux:       "a3da1a18f4fbea60beaf38f3af4fa4f4647b9ad0582f29ebfcb7ca8fa294c71f"
    sha256 cellar: :any, x86_64_linux:      "171dd32ecec0d3244cbaadf23481d77645b0e743632245f332d1440a6343f4ba"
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
