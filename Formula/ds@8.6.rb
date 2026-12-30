# typed: true
# frozen_string_literal: true

require File.expand_path("../Abstract/abstract-php-extension", __dir__)

# Class for Ds Extension
class DsAT86 < AbstractPhpExtension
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
    manifest_sha256 "3d6fa5881acb3140309166bf5518a8363d10f0797354241e76e604d41ed8a75c"
    sha256 cellar: :any_skip_relocation, arm64_golden_gate: "796ad6514caa272d63da52cbe53e4552fe33d886c55ac2cb7d3e4fb1bec3842c"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:       "076fefcaa9bd1d4e9a1df107974538f512944d3925e1d8ff0a3d0af10be438c3"
    sha256 cellar: :any_skip_relocation, arm64_sequoia:     "0134af818e050d806d2bdf94dc8133810037a99553dbe4ec9919ea913c19919f"
    sha256 cellar: :any,                 arm64_linux:       "54e4860422abad66afb7df06000773c80b195b5c1f70f3dcdc595e988d34b64c"
    sha256 cellar: :any,                 x86_64_linux:      "079fe740fd0fd78ce43b2c26e8b4c384ead3dd8fac2f7d33c40ee95ec5111fde"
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
