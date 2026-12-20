# typed: true
# frozen_string_literal: true

require File.expand_path("../Abstract/abstract-php-extension", __dir__)

# Class for Apcu Extension
class ApcuAT87 < AbstractPhpExtension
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
    manifest_sha256 "f3bd44ad572ed3bfde91239e9506d6529e017ac0e8102457793119986d4d6fac"
    sha256 cellar: :any_skip_relocation, arm64_golden_gate: "f94106c97bc5a2bbadc4b31420bc4a8f4bb9ec785dbc70895c1d27e88485e366"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:       "ca440ef0930abb23de05f3ddbfe1c29f8a2362cd4dd00271321493c7882ca888"
    sha256 cellar: :any_skip_relocation, arm64_sequoia:     "72b51e08dfd6d4d30aaf43fa7967c587ac7087be4352e391965a9c2249807cd9"
    sha256 cellar: :any,                 arm64_linux:       "fa25c055a131ea4cf7a62175faff911595c24b4b6745e14777dbe260a0b2b9d8"
    sha256 cellar: :any,                 x86_64_linux:      "81041e62c144531b55e6166186c186d07f85cfd587a7d81d2a98a84d9f465177"
  end

  def install
    Dir.chdir "apcu-#{version}"
    # PHP 8.7 removed Zend Signals and its interruption macros.
    inreplace %w[apc_lock.c apc_lock.h apc_mutex.c], /HANDLE_(?:UN)?BLOCK_INTERRUPTIONS\(\);/, ""
    safe_phpize
    system "./configure", "--prefix=#{prefix}", phpconfig, "--enable-apcu"
    system "make"
    prefix.install "modules/#{extension}.so"
    write_config_file
    add_include_files
  end
end
