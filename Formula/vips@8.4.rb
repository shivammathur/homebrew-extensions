# typed: true
# frozen_string_literal: true

require File.expand_path("../Abstract/abstract-php-extension", __dir__)

# Class for Vips Extension
class VipsAT84 < AbstractPhpExtension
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
    manifest_sha256 "e8096436a1027e4644bdbc6b1d71249dc06870d0ff18f44374b8c08c57570278"
    sha256 cellar: :any, arm64_golden_gate: "527db87817c95a815630450e5681affb8ab7eabd7fffa91f45fd106b62dbfac8"
    sha256 cellar: :any, arm64_tahoe:       "4ea753071cbab489715a60340056876a8d9954a5529754b8df04667010475f37"
    sha256 cellar: :any, arm64_sequoia:     "3f91b8ed2a788f870ee70ba1d5f2727c5eb3c4baf4e0a5389b8442162138052e"
    sha256 cellar: :any, arm64_linux:       "ab91b2f3882b8e33ac96f50f1b0e9938703977f311d3b2ca5d5529d9dee58122"
    sha256 cellar: :any, x86_64_linux:      "65355c4a623788f389a3b2bc2346beab266a1a4520bd053e1fb1e6d6922d3d42"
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
