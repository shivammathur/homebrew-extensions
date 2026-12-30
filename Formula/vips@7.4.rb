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
  revision 4
  head "https://github.com/libvips/php-vips-ext.git", branch: "master"
  license "MIT"

  livecheck do
    url "https://pecl.php.net/rest/r/vips/allreleases.xml"
    regex(/<v>(\d+\.\d+\.\d+(?:\.\d+)?)(?=<)/i)
  end

  bottle do
    root_url "https://ghcr.io/v2/shivammathur/extensions"
    manifest_sha256 "48e5836ab98736a159fdfd4b88b9cbe98f9cc4febea4ccc8e45b035fd0d19fa7"
    sha256 cellar: :any, arm64_golden_gate: "902997ee870cc225230bbdd31298f555a5588f252b9a69cc4775459cac807ef7"
    sha256 cellar: :any, arm64_tahoe:       "e511ebd2cecbd0db3cb04a78a931e739b38f9970cca843833d1423e637c04b45"
    sha256 cellar: :any, arm64_sequoia:     "93726b0b049240482fb97434fbe169f12db05a5a2e7b35f05cdaaecf3fdd5c6c"
    sha256 cellar: :any, arm64_linux:       "2140e30c6fdc1d9e6bcfe813ab412c93613461c230eda5a05fbbd87696721fd0"
    sha256 cellar: :any, x86_64_linux:      "dfbb6b5116a399cf54f2e76f357c8d2457592f096b59d0f314d8c06d8cc06dcb"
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
