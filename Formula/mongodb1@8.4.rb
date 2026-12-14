# typed: true
# frozen_string_literal: true

require File.expand_path("../Abstract/abstract-php-extension", __dir__)

# Class for Mongodb Extension
class Mongodb1AT84 < AbstractPhpExtension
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
    manifest_sha256 "df44b59e171efdeb77d044e00d163db105603e28a042f91118740057dff96d00"
    sha256 cellar: :any, arm64_golden_gate: "f7fc149cf7d7efe4a7e113cdde97f4574d43c35fa93b8b14a4e121477d6cc346"
    sha256 cellar: :any, arm64_tahoe:       "490b0b1baaef44d1e94ce3626bd9567b576ed90c128700385458091184a02839"
    sha256 cellar: :any, arm64_sequoia:     "139e7541d4c287dc5df87c7449edb0368928faa9a80545e885f49480231b463f"
    sha256 cellar: :any, arm64_linux:       "6df629b6c17002e6f4b6b6f6e9b5a04a26ac24d9fcf15063042ea92b09f5afee"
    sha256 cellar: :any, x86_64_linux:      "dfb55d2aa41c582ae70a1ca8deea2407f5cffac0c0921e66dca8a1de272c07ca"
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
