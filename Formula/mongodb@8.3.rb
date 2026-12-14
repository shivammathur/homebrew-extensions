# typed: true
# frozen_string_literal: true

require File.expand_path("../Abstract/abstract-php-extension", __dir__)

# Class for Mongodb Extension
class MongodbAT83 < AbstractPhpExtension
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
    manifest_sha256 "35e5f8ee2dd9ef12e7fd7e4f1df4b5275cb611d67d81b1d7315b64edb80e3342"
    sha256 cellar: :any, arm64_golden_gate: "d33a8bdb69dcaddbaffb658cd5e6162c4655ec726063485e6084ade9624063e3"
    sha256 cellar: :any, arm64_tahoe:       "08b2eb2353a17c0d68cc7dd2dfa60b1ac73a11f161d91bef99d3ae31f3450c02"
    sha256 cellar: :any, arm64_sequoia:     "fff1e6e2409fb0cb959c9b49f167990cacf4b0d4314b21437f316e4d8ee1e10e"
    sha256 cellar: :any, arm64_linux:       "cebebafd9a6380ef84e5982617c7ac531a0b6986a0dfc8d5a3166e16b8c406b2"
    sha256 cellar: :any, x86_64_linux:      "eb29a1e3fc1e93e1ac262f7b16ddceb1684f3c3e59b7c544129fac7deb20c610"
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
