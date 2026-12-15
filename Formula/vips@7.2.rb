# typed: true
# frozen_string_literal: true

require File.expand_path("../Abstract/abstract-php-extension", __dir__)

# Class for Vips Extension
class VipsAT72 < AbstractPhpExtension
  init
  desc "Vips PHP extension"
  homepage "https://github.com/libvips/php-vips-ext"
  url "https://pecl.php.net/get/vips-1.0.13.tgz"
  sha256 "4e655843e5ee8150c927c10853dfa0d2a3b924bc2453ed8fb5e5a2a90e686f8f"
  revision 3
  head "https://github.com/libvips/php-vips-ext.git", branch: "master"
  license "MIT"

  livecheck do
    url "https://pecl.php.net/rest/r/vips/allreleases.xml"
    regex(/<v>(\d+\.\d+\.\d+(?:\.\d+)?)(?=<)/i)
  end

  bottle do
    root_url "https://ghcr.io/v2/shivammathur/extensions"
    manifest_sha256 "04eab72eaf940334053b40dbbfb0e93752d737799f82853a706e5fdb4ce49957"
    sha256 cellar: :any, arm64_golden_gate: "f62ce0e1c5462675052576ffdb3db69afd1e50dd509f22ebf3a215e136161ad9"
    sha256 cellar: :any, arm64_tahoe:       "2d22e33adf7f782bedc1daf243b163b61fe14475cfc02e2ea31a4586e164a7be"
    sha256 cellar: :any, arm64_sequoia:     "ab4b9bba7e54041b0cd38dedadd71edf1b422022f732fe170ddeea4cb46935e6"
    sha256 cellar: :any, arm64_linux:       "1604e300cb706933abf7f32203020cc1b2d24855383d57657164908f8a54148b"
    sha256 cellar: :any, x86_64_linux:      "30cf4c1f6b300d3a592130e2e3cb3aa7ea9aedc8c7891d67cb76137e9617e284"
  end

  depends_on "gettext"
  depends_on "glib"
  depends_on "vips"

  def install
    args = %W[
      --with-vips=#{Utils::Path.formula_opt_prefix("vips")}
    ]
    if stable?
      Dir.chdir "vips-#{version}"
      inreplace "vips.c", "vips_snprintf", "g_snprintf"
    end
    safe_phpize
    system "./configure", "--prefix=#{prefix}", phpconfig, *args
    system "make"
    prefix.install "modules/#{extension}.so"
    write_config_file
    add_include_files
  end

  test do
    assert_match "Vips library version", shell_output("#{formula_opt_bin(php_formula)}/php --ri vips")
  end
end
