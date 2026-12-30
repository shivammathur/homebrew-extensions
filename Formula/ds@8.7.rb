# typed: true
# frozen_string_literal: true

require File.expand_path("../Abstract/abstract-php-extension", __dir__)

# Class for Ds Extension
class DsAT87 < AbstractPhpExtension
  init
  desc "Ds PHP extension"
  homepage "https://github.com/php-ds/ext-ds"
  url "https://pecl.php.net/get/ds-2.0.0.tgz"
  sha256 "52dfed624fbca90ad9e426f7f91a0929db3575a1b8ff6ea0cf2606b7edbc3940"
  revision 3
  head "https://github.com/php-ds/ext-ds.git", branch: "master"
  license "MIT"

  livecheck do
    url "https://pecl.php.net/rest/r/ds/allreleases.xml"
    regex(/<v>(\d+\.\d+\.\d+(?:\.\d+)?)(?=<)/i)
  end

  bottle do
    root_url "https://ghcr.io/v2/shivammathur/extensions"
    manifest_sha256 "c756b6489c570d91ab897891d2f15f6ceae1ee20d277f2a6b49d6a31207851f5"
    sha256 cellar: :any_skip_relocation, arm64_golden_gate: "5347c4e8c2de5aa7fda6e820c2bd89485a0055c8e19a5dbc5e393cb089121b32"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:       "254d5e3f8b4e9ca2d832e0fc462d94f9987c331ec51745ded56c88a25e522f84"
    sha256 cellar: :any_skip_relocation, arm64_sequoia:     "7537611abc300e6678faf6c31b00f2b4043d98a76a0a16950b7da0ee46a456a7"
    sha256 cellar: :any,                 arm64_linux:       "a7a3fc4ddcd434cad2912123638d992f56ebdb85f575b6e2acce4b9ec840a566"
    sha256 cellar: :any,                 x86_64_linux:      "7fff341f1ca2010c9a0c57fba4db9e6d0001b9529ebbea1de72f8eedcdba81f2"
  end

  priority "30"

  def install
    Dir.chdir "ds-#{version}"
    inreplace %w[
      src/php/handlers/php_heap_handlers.c
      src/php/handlers/php_map_handlers.c
      src/php/handlers/php_pair_handlers.c
      src/php/handlers/php_seq_handlers.c
      src/php/handlers/php_set_handlers.c
      src/php/objects/php_heap.h
      src/php/objects/php_map.h
      src/php/objects/php_seq.h
      src/php/objects/php_set.h
    ], "XtOffsetOf", "offsetof"
    inreplace "src/php/handlers/php_seq_handlers.c",
              'if (zend_parse_parameter(ZEND_PARSE_PARAMS_QUIET, 1, offset, "l", &index) == FAILURE) {',
              "bool failed = false; index = zval_try_get_long(offset, &failed); if (failed) {"
    safe_phpize
    system "./configure", "--prefix=#{prefix}", phpconfig, "--enable-ds"
    system "make"
    prefix.install "modules/#{extension}.so"
    write_config_file
    add_include_files
  end
end
