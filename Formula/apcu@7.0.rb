# typed: true
# frozen_string_literal: true

require File.expand_path("../Abstract/abstract-php-extension", __dir__)

# Class for Apcu Extension
class ApcuAT70 < AbstractPhpExtension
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
    manifest_sha256 "ce946f08642c9b40570ff4ffac0a91ffc173b89d11729d62c944a85d2a7d2d6a"
    sha256 cellar: :any_skip_relocation, arm64_golden_gate: "36e0bd72e181bbeff115c1598af9f70e9beabebe2d85be2c26cef26b5385433a"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:       "0b77100fefd20a91a35db29fee0f62091197013f29df0d35ff38307424c6d013"
    sha256 cellar: :any_skip_relocation, arm64_sequoia:     "4513a7d70b8860c5e5d73e54d0564e49461f69e6cd11565ec57cbfd4ca938efc"
    sha256 cellar: :any,                 arm64_linux:       "0bdfd22a75f147017bde383de6cc79c12aaee5d3d2160c72f04dc8e87a6a7a61"
    sha256 cellar: :any,                 x86_64_linux:      "8eef61ce193ede853f83eea819170c8c6ea0ec71daf0b18a5ff6100fd705e7bd"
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
