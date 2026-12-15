# typed: true
# frozen_string_literal: true

require File.expand_path("../Abstract/abstract-php-extension", __dir__)

# Class for Vips Extension
class VipsAT83 < AbstractPhpExtension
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
    manifest_sha256 "56d92f014f87d4e5f4e87cb5f39d644cf295902b1d228df0f387889935e3a6d1"
    sha256 cellar: :any, arm64_golden_gate: "c4c983d943102d5efa43c8f5c48d2a6274b267b8f4195e9bacef934af87bc45a"
    sha256 cellar: :any, arm64_tahoe:       "45a4ba20bbf02795bd2edc4358f12a12a5235cbd4c0c61103fa12aca08242cfb"
    sha256 cellar: :any, arm64_sequoia:     "598d88fbba56fdc7e20dd680dcd9af35aa922e72a49c75b33d7fff7e9478e449"
    sha256 cellar: :any, arm64_linux:       "dc421b2a4c832c083feef92ade4b411ee83b3c2ebb20bdd280a98196eaf1f27a"
    sha256 cellar: :any, x86_64_linux:      "f4746c5b16a40374f348bc5218bace12cdbb54f6924ce7822b673bdd87f5d9ca"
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
