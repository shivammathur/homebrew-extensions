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
    manifest_sha256 "782014e5fcc62b7c9954fc8901a00b4707fd6a8a613bea5eec0dcdee563ecdf3"
    sha256 cellar: :any, arm64_golden_gate: "5ab6b72fc8b759668191159bf42adde6a0635825ccbc746d2d94c0a54d5b4af1"
    sha256 cellar: :any, arm64_tahoe:       "ddcc42710269a108f94129052cd15b92f255373ccadde4cc6b95cd021d21e420"
    sha256 cellar: :any, arm64_sequoia:     "f7751b672f248abc4274a04153ee293af83357153b09d82fef906b9a8c35743b"
    sha256 cellar: :any, arm64_linux:       "b6bb52394997d8580af2808fa7f3cd1da837e35fd1a0906155fbdf98bdcee3a3"
    sha256 cellar: :any, x86_64_linux:      "1da25658226a0a837628526354ca391fc2dda8dd0cf17d3c6d2f902d0553936e"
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
