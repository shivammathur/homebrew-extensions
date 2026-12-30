# typed: true
# frozen_string_literal: true

require File.expand_path("../Abstract/abstract-php-extension", __dir__)

# Class for Couchbase Extension
class CouchbaseAT71 < AbstractPhpExtension
  init
  desc "Couchbase PHP extension"
  homepage "https://github.com/couchbase/php-couchbase"
  url "https://pecl.php.net/get/couchbase-2.6.2.tgz"
  sha256 "4f4c1a84edd05891925d7990e8425c00c064f8012ef711a1a7e222df9ad14252"
  revision 2
  head "https://github.com/couchbase/php-couchbase.git", branch: "master"
  license "Apache-2.0"

  bottle do
    root_url "https://ghcr.io/v2/shivammathur/extensions"
    manifest_sha256 "0d0f98917bcdd519b547537df541b8b4fcb95004adeb40d8a3e01d560afcc837"
    sha256 cellar: :any, arm64_golden_gate: "5507a6999a358379d153e055592593d3c063b56e4bc0d89fb18d6ee231b3c4c6"
    sha256 cellar: :any, arm64_tahoe:       "4c67a466b654c757ab09535bbc3248f1094232da509cc8dd7b5fc29a845a1ed5"
    sha256 cellar: :any, arm64_sequoia:     "6ac77436eef7ef6f77d89959c6058d6fbf138acbec8844c63ada476a128b647d"
    sha256 cellar: :any, arm64_linux:       "880b75846832e96608148974aa8f8a70e30702b20213a36e8e30733d2420b752"
    sha256 cellar: :any, x86_64_linux:      "3d8c27a2ab6456f18f7bc6fa05486888f0a03d86bce326a9b5e973f0dcba52bc"
  end

  depends_on "shivammathur/extensions/libcouchbase@2"
  depends_on "zlib"

  def install
    Dir.chdir "couchbase-#{version}"
    safe_phpize
    system "./configure",
           "--prefix=#{prefix}",
           phpconfig,
           "--with-couchbase=#{Utils::Path.formula_opt_prefix("libcouchbase@2")}"
    system "make"
    prefix.install "modules/#{extension}.so"
    write_config_file
    add_include_files
  end
end
