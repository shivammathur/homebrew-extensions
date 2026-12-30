# typed: true
# frozen_string_literal: true

require File.expand_path("../Abstract/abstract-php-extension", __dir__)

# Class for Couchbase Extension
class CouchbaseAT70 < AbstractPhpExtension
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
    manifest_sha256 "e72f7137ac5fb91dfd8545e768d79bee5bd0451f73e69b85632462305c04b904"
    sha256 cellar: :any, arm64_golden_gate: "c5bab2372de45957a88ed1fb60356e71f6b4aceaa16ee20dd369210a3df0e53c"
    sha256 cellar: :any, arm64_tahoe:       "8368e8a7d50533d8bca7f49b36440853cfc9dde034713c0d4462b87cdb884e6d"
    sha256 cellar: :any, arm64_sequoia:     "57f4896a1d8ee40bb1d4b6903fc2e70d397e5286e349ac5448c901ee759c3555"
    sha256 cellar: :any, arm64_linux:       "0dd2032761ab2234ce931ab219251b7daa0eb77f9dff9554348aafb42c96abf5"
    sha256 cellar: :any, x86_64_linux:      "dea25bf708a28c023d83fce35340766f761a545827faa73e4a22f45d8bf6d1cd"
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
