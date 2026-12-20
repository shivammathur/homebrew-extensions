# typed: true
# frozen_string_literal: true

require File.expand_path("../Abstract/abstract-php-extension", __dir__)

# Class for Apcu Extension
class ApcuAT85 < AbstractPhpExtension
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
    manifest_sha256 "8d7e3afedcda5687a6a8bc4c55b4c8f01e0970d3d957046c5d571bd7210fa638"
    sha256 cellar: :any_skip_relocation, arm64_golden_gate: "4c06f836603e41fd388686024b45db0c05a642bc45b8394302dc893d16c33a09"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:       "26c372266b630f10c38bea44621250e89e027b2bbd1601bd8b2ec124158f560b"
    sha256 cellar: :any_skip_relocation, arm64_sequoia:     "72dfdf679c82f5a0f8229ba2173855aa5d26ef65cbf953448e837deac2130645"
    sha256 cellar: :any,                 arm64_linux:       "6132538e4616a0a61ff029f60817b13c242226ad2ba409a027e8494c009c9e0b"
    sha256 cellar: :any,                 x86_64_linux:      "3ee9a9bf14337397884b4e2af1dfa185738beedc3905fa9cb1aba27506f0f7aa"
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
