# typed: true
# frozen_string_literal: true

require File.expand_path("../Abstract/abstract-php-extension", __dir__)

# Class for Mongodb Extension
class Mongodb1AT83 < AbstractPhpExtension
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
    manifest_sha256 "65913315a919ab334d75f4a07a9ce6b448786f236352c00add2b74c5e83efb0e"
    sha256 cellar: :any, arm64_golden_gate: "34a9038aa15d6be7aaa1448e34e4c3775f768388ac321a16e42e41ba116b8001"
    sha256 cellar: :any, arm64_tahoe:       "130efaae2e85825eac05629f2ebd82372488e49a213486f47e4eece2de559ed2"
    sha256 cellar: :any, arm64_sequoia:     "48be4b02bc96ca5d8f9504510a25777b7a08caef6e561cf31da4dbcab9613f7c"
    sha256 cellar: :any, arm64_linux:       "11213b6fb0bc80a4e21304fe0a1ff49e03025b8a178a57a8fadab41f6d2dc401"
    sha256 cellar: :any, x86_64_linux:      "825c540e766d33374861520bc2389cf85dbc2ef5fb3e78733f01daed9ca96800"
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
