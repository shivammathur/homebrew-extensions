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
  revision 5
  head "https://github.com/libvips/php-vips-ext.git", branch: "master"
  license "MIT"

  livecheck do
    url "https://pecl.php.net/rest/r/vips/allreleases.xml"
    regex(/<v>(\d+\.\d+\.\d+(?:\.\d+)?)(?=<)/i)
  end

  bottle do
    root_url "https://ghcr.io/v2/shivammathur/extensions"
    manifest_sha256 "17eddbec0b0a9c2eba94b30e8bdbcf0f018cbe012fc296e750f82a55ed06959b"
    sha256 cellar: :any, arm64_golden_gate: "1a35d2b13acc301416cefbd58eb0b5dfce1b615def90cba7002f6d8944db44af"
    sha256 cellar: :any, arm64_tahoe:       "c13df803175956039a60acbadea7936ad9d473d26c47b6bb95e8d20aae09b011"
    sha256 cellar: :any, arm64_sequoia:     "c556856836a1316b90905efc53e6614ace284862dc3882fb6e0a6ec9b7b02860"
    sha256 cellar: :any, arm64_linux:       "bcba96e778cc83948d8b848f66668a47b0480e2231d9838e2d64def97ddb2737"
    sha256 cellar: :any, x86_64_linux:      "e556cdefd5d8d733d51d0deb3fc8cb724591e64d525f0b2235f04281ee2bd976"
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
