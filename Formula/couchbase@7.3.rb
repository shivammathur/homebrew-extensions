# typed: true
# frozen_string_literal: true

require File.expand_path("../Abstract/abstract-php-extension", __dir__)

# Class for Couchbase Extension
class CouchbaseAT73 < AbstractPhpExtension
  init
  desc "Couchbase PHP extension"
  homepage "https://github.com/couchbase/php-couchbase"
  url "https://pecl.php.net/get/couchbase-3.2.2.tgz"
  sha256 "d8bd785ccce818e0beb9694cd02ab01ed26e0cf9b19217d2bc2e92b38b21c9c1"
  revision 2
  head "https://github.com/couchbase/php-couchbase.git", branch: "master"
  license "Apache-2.0"

  bottle do
    root_url "https://ghcr.io/v2/shivammathur/extensions"
    manifest_sha256 "b71c8aff6054ce2bc808039fccbe13275ec2d318f725f369c66221908256a958"
    sha256 cellar: :any, arm64_golden_gate: "66091873e549175918a199d0308c1fdef47662b9731dfe419ff0742da8e36553"
    sha256 cellar: :any, arm64_tahoe:       "9835b05a095feff3df54f9e4c71f0fe49755a4f09094bc9020abcadb3d2f7702"
    sha256 cellar: :any, arm64_sequoia:     "5f7595e911e9c774d537362bebff74d56b88ef549a8e1ddfbf9874c532b461fd"
    sha256 cellar: :any, arm64_linux:       "a3d80708da80c384944ef191c5199f7b3ab3aafe8903103b2c74c13a38a51995"
    sha256 cellar: :any, x86_64_linux:      "d7085e60211ed9cd9f6737ef2ffff41c14332c5852fa82efedf72b817186ebb6"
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
