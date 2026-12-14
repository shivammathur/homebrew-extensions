# typed: true
# frozen_string_literal: true

require File.expand_path("../Abstract/abstract-php-extension", __dir__)

# Class for Mongodb Extension
class MongodbAT80 < AbstractPhpExtension
  init
  desc "Mongodb PHP extension"
  homepage "https://github.com/mongodb/mongo-php-driver"
  url "https://pecl.php.net/get/mongodb-1.20.1.tgz"
  sha256 "614e57594918feb621f525e6516d59ce09b78f5172355ba8afb6c2207c1ce900"
  revision 4
  head "https://github.com/mongodb/mongo-php-driver.git", branch: "v1.20"
  license "Apache-2.0"

  bottle do
    root_url "https://ghcr.io/v2/shivammathur/extensions"
    manifest_sha256 "c71943525c5c1c707d9d8a8d42ab69fee4c99efc057586e11f02ec3ec0fcc193"
    sha256 cellar: :any, arm64_golden_gate: "7c424341ff884f87a466291835833c1de847a650662f1e985cbcc2049410981e"
    sha256 cellar: :any, arm64_tahoe:       "c200018aa07e65508b06f19bfbb0ddbfbd839d64deed8282b57f09aa4636e32b"
    sha256 cellar: :any, arm64_sequoia:     "6dc3f037040c1ce185d84b876e014be08222b2d9bb8694e956cb7055c8d97259"
    sha256 cellar: :any, arm64_linux:       "badb1a8e9a052e252c8e0d895f2f3c211889d8600b3cae823c2a1109e10dccb2"
    sha256 cellar: :any, x86_64_linux:      "363614f061fa9b58cb9da2478058856c30662b747fb73c119df7a2450b56e573"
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
