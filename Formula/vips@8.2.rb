# typed: true
# frozen_string_literal: true

require File.expand_path("../Abstract/abstract-php-extension", __dir__)

# Class for Vips Extension
class VipsAT82 < AbstractPhpExtension
  init
  desc "Vips PHP extension"
  homepage "https://github.com/libvips/php-vips-ext"
  url "https://pecl.php.net/get/vips-1.0.13.tgz"
  sha256 "4e655843e5ee8150c927c10853dfa0d2a3b924bc2453ed8fb5e5a2a90e686f8f"
  revision 4
  head "https://github.com/libvips/php-vips-ext.git", branch: "master"
  license "MIT"

  livecheck do
    url "https://pecl.php.net/rest/r/vips/allreleases.xml"
    regex(/<v>(\d+\.\d+\.\d+(?:\.\d+)?)(?=<)/i)
  end

  bottle do
    root_url "https://ghcr.io/v2/shivammathur/extensions"
    manifest_sha256 "efc8fb76fff2779fb35c5fe63e99ba8a4ff2482a256a86eff690716581a0c85c"
    sha256 cellar: :any, arm64_golden_gate: "9336a62d960f8a691ebfe1fe1b5b9b1c7b3904fe33781b6bc2bd8e3d0bb19246"
    sha256 cellar: :any, arm64_tahoe:       "4ee6608a5b7ede3931557fc6e76f4a89c25400111980802b204818a7bfdc0146"
    sha256 cellar: :any, arm64_sequoia:     "c1914c78802ba274d12c96ccac6e22c8b4d29bf04bd9a041b06b2b29dfbfcc74"
    sha256 cellar: :any, arm64_linux:       "16bbf3ae9dbf4314a33a2123b04fbbce9667f38aeb161ab58f802a8d70f95ca9"
    sha256 cellar: :any, x86_64_linux:      "ac34e44323cb623e68a840b509344aae71663fee6c37b8e36683e04a97739d65"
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
