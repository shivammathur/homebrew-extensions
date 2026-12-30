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
  revision 4
  head "https://github.com/libvips/php-vips-ext.git", branch: "master"
  license "MIT"

  livecheck do
    url "https://pecl.php.net/rest/r/vips/allreleases.xml"
    regex(/<v>(\d+\.\d+\.\d+(?:\.\d+)?)(?=<)/i)
  end

  bottle do
    root_url "https://ghcr.io/v2/shivammathur/extensions"
    manifest_sha256 "96bf51ac3a95bc8a04412ad5bd3686c5de3b60cf2f4fb3db40eaaa65dd85c707"
    sha256 cellar: :any, arm64_golden_gate: "222292a68a19f51655bba0a293e14c9742451bde9e79d14ea1a75968b6bb8600"
    sha256 cellar: :any, arm64_tahoe:       "f33680068fe2cf22b7dd5efd180635bb5121e46634fb91339e822a0eaed667d0"
    sha256 cellar: :any, arm64_sequoia:     "f1d1781cfdf5cfbd8ea1c7bf85ae9eb2627affb3e9030f240de26e4aef7d3c05"
    sha256 cellar: :any, arm64_linux:       "45aa920fdfdf68f84b39d50595ff386f77e0e4849116e7c4fdf26e69f033c848"
    sha256 cellar: :any, x86_64_linux:      "cec07ba3fc934067b73f4efa0b4a2578eb92655ae777220f61cafda24bc6f73e"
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
