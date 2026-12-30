# typed: true
# frozen_string_literal: true

require File.expand_path("../Abstract/abstract-php-extension", __dir__)

# Class for Raphf Extension
class RaphfAT87 < AbstractPhpExtension
  init
  desc "Raphf PHP extension"
  homepage "https://github.com/m6w6/ext-raphf"
  url "https://pecl.php.net/get/raphf-2.0.2.tgz"
  sha256 "7e782fbe7b7de2b5f1c43f49d9eb8c427649b547573564c78baaf2b8f8160ef4"
  revision 3
  compatibility_version 1
  head "https://github.com/m6w6/ext-raphf.git", branch: "master"
  license "BSD-2-Clause"

  livecheck do
    url "https://pecl.php.net/rest/r/raphf/allreleases.xml"
    regex(/<v>(\d+\.\d+\.\d+(?:\.\d+)?)(?=<)/i)
  end

  bottle do
    root_url "https://ghcr.io/v2/shivammathur/extensions"
    manifest_sha256 "ceb5cd8aac13b88d19f39643cc7aaede86a45570320d09e9dbcfe440d48f8098"
    sha256 cellar: :any_skip_relocation, arm64_golden_gate: "93c8843138a40c424e2ed6eb3a89a30ecf25a3103e7d3ed3003d884498fda19a"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:       "784dea2658f423ef596b8bd8cf204aab76e6183d0e99193d46049bc9e22a829e"
    sha256 cellar: :any_skip_relocation, arm64_sequoia:     "481a54461d5d282220661a85c2d679558917685270dbff41a59668e116b384d1"
    sha256 cellar: :any,                 arm64_linux:       "c759f814c0ee63966e65b4e3984853cc91f8215f61be02db6340879a91795c5b"
    sha256 cellar: :any,                 x86_64_linux:      "1b22b8a217c00f3d41800ed0b9c265948eedbd6216b76bcc3171c678023488c9"
  end

  def install
    Dir.chdir "raphf-#{version}"
    patch_spl_symbols
    inreplace %w[src/php_raphf_api.h src/php_raphf_api.c], "ZEND_RESULT_CODE", "zend_result"
    inreplace "src/php_raphf_api.c", "zval_dtor", "zval_ptr_dtor_nogc"
    safe_phpize
    system "./configure", "--prefix=#{prefix}", phpconfig, "--enable-raphf"
    system "make"
    prefix.install "modules/#{extension}.so"
    write_config_file
    add_include_files
  end
end
