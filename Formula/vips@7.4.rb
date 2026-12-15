# typed: true
# frozen_string_literal: true

require File.expand_path("../Abstract/abstract-php-extension", __dir__)

# Class for Vips Extension
class VipsAT74 < AbstractPhpExtension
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
    manifest_sha256 "0f59bf3dd9d1697850faeb59e61dd6a901d10026ade5ade87a029f526808eb7f"
    sha256 cellar: :any, arm64_golden_gate: "6f1f81702669457b84223c94d0b250c4102b25d41e83ae7dddf6abc14075f871"
    sha256 cellar: :any, arm64_tahoe:       "281d8974bc88f28a3522a15c408d9a2ef878b523f909af5592ab90cec13e6533"
    sha256 cellar: :any, arm64_sequoia:     "5344cdc276cfd215a74b19b8397ae483a1872bac26887090195d364bc1dc2648"
    sha256 cellar: :any, arm64_linux:       "aa1133dea6936650cc305cc9857b139bc525c7d46a686504f2ad599bd9bf3aef"
    sha256 cellar: :any, x86_64_linux:      "b9e9cce31997f9f190231b229e762ec35dcfbc6178bebdf807cef88f5ecfa89b"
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
