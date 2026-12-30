# typed: true
# frozen_string_literal: true

require File.expand_path("../Abstract/abstract-php-extension", __dir__)

# Class for Couchbase Extension
class CouchbaseAT72 < AbstractPhpExtension
  init
  desc "Couchbase PHP extension"
  homepage "https://github.com/couchbase/php-couchbase"
  url "https://pecl.php.net/get/couchbase-3.0.4.tgz"
  sha256 "f9536473a4bc113ee5712ea0d4c1bd9b26a51662ca14a8490de7293181662f47"
  revision 2
  head "https://github.com/couchbase/php-couchbase.git", branch: "master"
  license "Apache-2.0"

  bottle do
    root_url "https://ghcr.io/v2/shivammathur/extensions"
    manifest_sha256 "c18537b353063c55a4f0254a400227f3ede658ef64bfce3cb276bc376a66fe59"
    sha256 cellar: :any, arm64_golden_gate: "7f30262e5287f76327b77a17cdd391baaf2ead0de1c7eaadc3d65ffb81f97a9c"
    sha256 cellar: :any, arm64_tahoe:       "818497275d99adcba65c5b498267c383de5486c91a01300a258fd51cc39c82fc"
    sha256 cellar: :any, arm64_sequoia:     "cbd8aa71bfd71c769d7ec4d521214d2f52d85038e48f4cf75852992c03c0754c"
    sha256 cellar: :any, arm64_linux:       "93cf67c65fb90fa14d6f942ca50954eaf5f0fa2f8a8a5cef4448f7e75e60bafd"
    sha256 cellar: :any, x86_64_linux:      "bb868b2ea927367446b50e0eb47070e1d1b387023ed8492f88fa6450177b8bca"
  end

  depends_on "libcouchbase"
  depends_on "zlib"

  def install
    Dir.chdir "couchbase-#{version}"
    safe_phpize
    system "./configure",
           "--prefix=#{prefix}",
           phpconfig,
           "--with-couchbase=#{Utils::Path.formula_opt_prefix("libcouchbase")}"
    system "make"
    prefix.install "modules/#{extension}.so"
    write_config_file
    add_include_files
  end
end
