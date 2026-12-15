# typed: true
# frozen_string_literal: true

require File.expand_path("../Abstract/abstract-php-extension", __dir__)

# Class for Vips Extension
class VipsAT73 < AbstractPhpExtension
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
    manifest_sha256 "d8023676dacb4a25fc1b50fb857369e6a1456a0cce464ca1f9d7816e2731d59d"
    sha256 cellar: :any, arm64_golden_gate: "038e37e281a7732b2a6e5e93e10b05e8a5392289ec7b45cbae3754ad7571ad48"
    sha256 cellar: :any, arm64_tahoe:       "3e812a26cf479fa399634bae4039e1eb282f5d92cba9147bed48e0f3b4206692"
    sha256 cellar: :any, arm64_sequoia:     "521e9e780c85b60563cdafbed56873df8d30ea58002a4c8fbd98886d668f3727"
    sha256 cellar: :any, arm64_linux:       "3d824ad8df38f241c9455c5cccd0fb978b8e1bf0af6536f4624c82089aa91f3a"
    sha256 cellar: :any, x86_64_linux:      "86f70acf47d263e61a137023593643c76a0d4067dab26d78621e01cd0c114c5e"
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
