# typed: true
# frozen_string_literal: true

require File.expand_path("../Abstract/abstract-php-extension", __dir__)

# Class for Apcu Extension
class ApcuAT80 < AbstractPhpExtension
  init
  desc "Apcu PHP extension"
  homepage "https://github.com/krakjoe/apcu"
  url "https://pecl.php.net/get/apcu-5.2.0.tgz"
  sha256 "3ee4330c8405c30f2befa8af0824d634cd8a08abf0393f999a56d2e44069281b"
  head "https://github.com/krakjoe/apcu.git", branch: "master"
  license "PHP-3.01"

  livecheck do
    url "https://pecl.php.net/rest/r/apcu/allreleases.xml"
    regex(/<v>(\d+\.\d+\.\d+(?:\.\d+)?)(?=<)/i)
  end

  bottle do
    root_url "https://ghcr.io/v2/shivammathur/extensions"
    manifest_sha256 "d8da46213bc9efac126d801ca9d8084db1125d519bb79505ce55cdc18ddb0913"
    sha256 cellar: :any_skip_relocation, arm64_golden_gate: "b8154c62239d2d0336c906de95f47041f59ac48eae707f5c5c777180628b4bc3"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:       "1beb446ff90134c76bcd40e82a996a1bbad60010567142dee196a6a697045315"
    sha256 cellar: :any_skip_relocation, arm64_sequoia:     "63b97f643ca217af3ab2fb70af31d1a907de9f9b7a0d836d4d67ac100e06e2f5"
    sha256 cellar: :any,                 arm64_linux:       "b0a550b60eb21c9319196ab77a6809bcc9961ff2db9a19f3ad9ce06ae3963269"
    sha256 cellar: :any,                 x86_64_linux:      "4d6fbe322ee6a423378ada4f7d0a3f38a20d930465149a3b108e0071e5076403"
  end

  def install
    Dir.chdir "apcu-#{version}"
    safe_phpize
    system "./configure", "--prefix=#{prefix}", phpconfig, "--enable-apcu"
    system "make"
    prefix.install "modules/#{extension}.so"
    write_config_file
    add_include_files
  end
end
