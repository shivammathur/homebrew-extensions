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
    manifest_sha256 "46527f3b1c9eee0dc9db87145db6757def700492abc00abca2bff1720e23fdbd"
    sha256 cellar: :any, arm64_golden_gate: "0d96a7be977c531997326ebf398f83bf29fd68854bb7640f6c69b4582e0d838a"
    sha256 cellar: :any, arm64_tahoe:       "825b3227e2022f4d52fd69ef558b9bd2181abe75e52b203290f1de821e3f3a48"
    sha256 cellar: :any, arm64_sequoia:     "df96f68112febd9f632bddad8220c5fb22de03ce3734e7e044d441b9679dea64"
    sha256 cellar: :any, arm64_linux:       "ea4a4d4550a7af506ffb088476316c8873582cde19025b21db9bdb6336224cd3"
    sha256 cellar: :any, x86_64_linux:      "56631479b9aa661893dbb7c0280a3e8e99f75368a8d4191ee0c4193bc9bd986d"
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
