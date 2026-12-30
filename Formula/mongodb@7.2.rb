# typed: true
# frozen_string_literal: true

require File.expand_path("../Abstract/abstract-php-extension", __dir__)

# Class for Mongodb Extension
class MongodbAT72 < AbstractPhpExtension
  init
  desc "Mongodb PHP extension"
  homepage "https://github.com/mongodb/mongo-php-driver"
  url "https://pecl.php.net/get/mongodb-1.16.2.tgz"
  sha256 "d630cf32a73b6e5e05d2806782d35e06d24b7d5c83cfec08239549e6b6a600b2"
  revision 5
  head "https://github.com/mongodb/mongo-php-driver.git", branch: "v1.16"
  license "Apache-2.0"

  bottle do
    root_url "https://ghcr.io/v2/shivammathur/extensions"
    manifest_sha256 "0808657139842ef927a485b1010204cfc8ca09f6abb6434433d3abfcc3d28a2f"
    sha256 cellar: :any, arm64_golden_gate: "4d4d82d7d49c227a5a359afce8e53d1fddbde72cc390ee628b49380ffe57035e"
    sha256 cellar: :any, arm64_tahoe:       "42c7d1e4051132906231ef366c918466247f5a6ebf41bab10c8e3fc532085095"
    sha256 cellar: :any, arm64_sequoia:     "2dee744922bc10c095762d70ed5bc26aa97b880bf82887074c434000402bd5bf"
    sha256 cellar: :any, arm64_linux:       "ecbb071b1a8289674a6659947520d59b81b1b560453a5ef291147764cce3f80f"
    sha256 cellar: :any, x86_64_linux:      "81fd38f4dcc0267d8f0207aebb319221a7a6a74f58cbc1f2c7eb3f287289a911"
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
