# typed: true
# frozen_string_literal: true

require File.expand_path("../Abstract/abstract-php-extension", __dir__)

# Class for Vips Extension
class VipsAT85 < AbstractPhpExtension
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
    manifest_sha256 "e0273e318767cdb0acdc9e18107f72680770943f17f60c3ed0a2e7f516282eeb"
    sha256 cellar: :any, arm64_golden_gate: "b3e88c4939bc3839cd495f5fd480891efe37a1689d6e3a5d13285d7391fb36d7"
    sha256 cellar: :any, arm64_tahoe:       "60107c7fc282a688c977b689df88c10b4a60cfb4b43a0fa01c0096d9b627a6b4"
    sha256 cellar: :any, arm64_sequoia:     "842b6f1372436a19fcb4dfd5a0c5427d97d446a7a68362aa46d2bb9a65a8e3fb"
    sha256 cellar: :any, arm64_linux:       "806244976b7f3154fefc66cf0c5c5b6a428124bd3502b04e1a9591f09c3a3dc8"
    sha256 cellar: :any, x86_64_linux:      "70ac15f9bb183835848fb282781ef8e9831af28b95c7634be8d88bad7135c58e"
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
