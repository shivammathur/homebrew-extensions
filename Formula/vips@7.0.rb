# typed: true
# frozen_string_literal: true

require File.expand_path("../Abstract/abstract-php-extension", __dir__)

# Class for Vips Extension
class VipsAT70 < AbstractPhpExtension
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
    manifest_sha256 "fafd5b6e0579569db30a661c7f5249d8470b0ec4f13f8aa7d02f36218b66f6bd"
    sha256 cellar: :any, arm64_golden_gate: "06a0c9105f9e5247f50db1e4cbf5b84f7ebf4dbc78a7194ed77ba21806db1c4a"
    sha256 cellar: :any, arm64_tahoe:       "7609fa1836a4d8e9df38af957e9b9327a4cfbb1996c01628124136ef244987fc"
    sha256 cellar: :any, arm64_sequoia:     "37d3976ebe0dba6cdb49d538916bf4f5e9a7955e1d6d7f158ddb87ee1caa1107"
    sha256 cellar: :any, arm64_linux:       "06fa4df16a615f0b09256cbdeb483fb2869b2316cec31d121b3e5d25e679f0cb"
    sha256 cellar: :any, x86_64_linux:      "90500693dc982e71c1927b08c2b7c27053af9fac00528670f8073222a8ce9264"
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
