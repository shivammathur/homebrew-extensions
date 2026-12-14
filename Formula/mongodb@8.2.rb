# typed: true
# frozen_string_literal: true

require File.expand_path("../Abstract/abstract-php-extension", __dir__)

# Class for Mongodb Extension
class MongodbAT82 < AbstractPhpExtension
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
    manifest_sha256 "10c8c7f76b866b1db73d052a1c831c004340400f45ef553956978d5a0209cf88"
    sha256 cellar: :any, arm64_golden_gate: "1010d041cfb4472132f6bd1030fcdd6239c366dba8a21cef984cd1440988722f"
    sha256 cellar: :any, arm64_tahoe:       "0556c06907b2e500ba8b5fba742d3df5801e9289839405b8e415bea7d10d7894"
    sha256 cellar: :any, arm64_sequoia:     "27daa3d627245bf6131b29f7fd67cb709e150cdfd4403da77ca713a1790c7b37"
    sha256 cellar: :any, arm64_linux:       "afc2233fc5259a3af977d42e02f26b426aaffb986240641fbeeb0136534359a2"
    sha256 cellar: :any, x86_64_linux:      "2706f6909b84f95aca653422278673edda24ce64a967ca2a5278be046eee8d4c"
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
