# typed: true
# frozen_string_literal: true

require File.expand_path("../Abstract/abstract-php-extension", __dir__)

# Class for Vips Extension
class VipsAT71 < AbstractPhpExtension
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
    manifest_sha256 "48edcadee063659ddd10e6b481aced6f8da1f91cf1f5a3867d960d9ad9055a35"
    sha256 cellar: :any, arm64_golden_gate: "1d6d2be2a0fc89a5037737b2900bf3d401ec823a2deeaa8d352e4e1c50a614cb"
    sha256 cellar: :any, arm64_tahoe:       "c84ded224c9e227b0223102d947bdd31dd0400b66caee0740f4b0c0740d37111"
    sha256 cellar: :any, arm64_sequoia:     "8e49b52c24465cb691ff56fe5e137561aa8dc74e456919cad0cfc1db7b88f9a6"
    sha256 cellar: :any, arm64_linux:       "95dae77416309027ae0b5a5f29cf9b6d20d9113aa46cc648cf8d9c5fcb13f0dd"
    sha256 cellar: :any, x86_64_linux:      "c7c348636d1c7f1672106fdb6a86182137119f10ebab3793a6dcbc4b047f0edb"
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
