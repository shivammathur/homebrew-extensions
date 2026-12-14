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
    manifest_sha256 "2be884dcb840f7b201928393a577b6be2869e6c3efb142eff27273f65ea35ea5"
    sha256 cellar: :any, arm64_golden_gate: "a0899750dae8e4f013e290f225c7a1c9cbbd2b4cb578028fe9cb9b082f72182c"
    sha256 cellar: :any, arm64_tahoe:       "77aea09be1cf54f3b349c1717fb1070fa8fe3e3a9bf195737dd2d63683d6ef55"
    sha256 cellar: :any, arm64_sequoia:     "235e3d3187c88a66192d55031734cb3c01ab84295bd4061c5bb6e65b6481eec3"
    sha256 cellar: :any, arm64_linux:       "b11facb0f8cf5987ca9304280892067fd89890702ec80a507e6a3b4cb19c52ac"
    sha256 cellar: :any, x86_64_linux:      "815e06da3bc6ffa1070d7061cc9e218d7f9b8b4a9739fa235ad06e081652973d"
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
