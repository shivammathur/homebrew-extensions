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
  revision 4
  head "https://github.com/libvips/php-vips-ext.git", branch: "master"
  license "MIT"

  livecheck do
    url "https://pecl.php.net/rest/r/vips/allreleases.xml"
    regex(/<v>(\d+\.\d+\.\d+(?:\.\d+)?)(?=<)/i)
  end

  bottle do
    root_url "https://ghcr.io/v2/shivammathur/extensions"
    manifest_sha256 "edc9dbc9e7b753ebe79241ca77a085053d6c7635e2b4550e113914599e1a2b28"
    sha256 cellar: :any, arm64_golden_gate: "12f13db5e440092f51c1c9d7bcea02796759d0840b0dc79f39518fcfd03ccf00"
    sha256 cellar: :any, arm64_tahoe:       "d6f9da5767bdb8316c9ce2c6ea00174fb58e38af39f1bbe22c9b83ec86f35e85"
    sha256 cellar: :any, arm64_sequoia:     "8970236275d621d2571fef645786863d67dcc3e743cb21e3f4628735cda53136"
    sha256 cellar: :any, arm64_linux:       "89570b37a89d04e31abca8b5e6feee6234712fa90f3799a0ef80d33cc042921e"
    sha256 cellar: :any, x86_64_linux:      "d3f2f157843e24ddf00174aa12998275a5fd94459bcd6974199dd6375500d663"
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
