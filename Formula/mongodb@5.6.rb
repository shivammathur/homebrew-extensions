# typed: true
# frozen_string_literal: true

require File.expand_path("../Abstract/abstract-php-extension", __dir__)

# Class for Mongodb Extension
class MongodbAT56 < AbstractPhpExtension
  init
  desc "Mongodb PHP extension"
  homepage "https://github.com/mongodb/mongo-php-driver"
  url "https://pecl.php.net/get/mongodb-1.7.5.tgz"
  sha256 "e48a07618c0ae8be628299991b5f481861c891a22544a2365a63361cc181c379"
  revision 7
  head "https://github.com/mongodb/mongo-php-driver.git", branch: "v1.7"
  license "Apache-2.0"

  bottle do
    root_url "https://ghcr.io/v2/shivammathur/extensions"
    manifest_sha256 "3c1cf32fdc26890894b6aebdc3a95b06eb92c44e0306dc5654f35db78256f3a6"
    sha256 cellar: :any, arm64_golden_gate: "970d3b2fdcfa45abb12f7f5cd26ec2e28627bf9855024298016dbd9a98f6c31d"
    sha256 cellar: :any, arm64_tahoe:       "e704167b2a0183d8654acc796a439e322d1e8aea5fc735222a648e44052fac84"
    sha256 cellar: :any, arm64_sequoia:     "9ffb92e899c7fa8b147773782ec3ecce49b23cdfa031000d54ba79e77ea5d168"
    sha256 cellar: :any, arm64_linux:       "b5cd12dcab14e96235e93406ed78f62e2f23512641e498167e3cf61d9edd19c6"
    sha256 cellar: :any, x86_64_linux:      "038ac689278e7c3ab8b4cd813bf3f35cd1a8e481c8228c2c17924da44cc430e8"
  end

  depends_on "cyrus-sasl"
  depends_on "icu4c@79"
  depends_on "openssl@4"
  depends_on "snappy"

  on_linux do
    depends_on "zlib-ng-compat"
  end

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
