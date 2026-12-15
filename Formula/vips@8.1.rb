# typed: true
# frozen_string_literal: true

require File.expand_path("../Abstract/abstract-php-extension", __dir__)

# Class for Vips Extension
class VipsAT81 < AbstractPhpExtension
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
    manifest_sha256 "416c5bd5d5ed373efaec993950afcd644b0d1e9afde23938ac7c9ae6732712c4"
    sha256 cellar: :any, arm64_golden_gate: "0a16ecf6c8a4351ec698339267bd7bb72c26b220b77229cfc3e08f283b424c46"
    sha256 cellar: :any, arm64_tahoe:       "7af51bb678465428c0be0567edd77ae481e935990a1c7487fcde37348542e17c"
    sha256 cellar: :any, arm64_sequoia:     "01cf8e53b42c01e1704d853f481c138e2231a95a66d5f1b18442306267eac27d"
    sha256 cellar: :any, arm64_linux:       "19189b63f6f5cc5b5df4f73fc7c7a6912defbfe36ef0bf58c594e9e98e7f67ec"
    sha256 cellar: :any, x86_64_linux:      "6b62fb79343405de5bdf0e0214f78b7b268d5c3c5da89bcdd71d2e7999cd923c"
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
