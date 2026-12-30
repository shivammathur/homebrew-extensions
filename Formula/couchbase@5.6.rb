# typed: true
# frozen_string_literal: true

require File.expand_path("../Abstract/abstract-php-extension", __dir__)

# Class for Couchbase Extension
class CouchbaseAT56 < AbstractPhpExtension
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
    manifest_sha256 "9dd8089e4ab5d46ecfcc4b7d79ca52894e984eba7fea0c07edf13d0840690f30"
    sha256 cellar: :any, arm64_golden_gate: "32b15686e59b3581338b594bc55c8e196079d3e842bcf55e9b9051ef2c743ea6"
    sha256 cellar: :any, arm64_tahoe:       "41b42fbfae6397721a44090d3f8a999cdd557ef73cce0e1831c85da1c00c68bc"
    sha256 cellar: :any, arm64_sequoia:     "d819f2e4c213dcb0cabd163ba6effdd1dc11565195718bcddeab90c24c054592"
    sha256 cellar: :any, arm64_linux:       "6bbab7f42b25b39ed37cf4cde155ef82dc880bddc289042392099745902a7c93"
    sha256 cellar: :any, x86_64_linux:      "d6548e254431ad60e43b7a366b6d2ebc99e5bef010c7221e54ce57bf93a385c5"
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
