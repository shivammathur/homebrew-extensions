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
  revision 4
  head "https://github.com/libvips/php-vips-ext.git", branch: "master"
  license "MIT"

  livecheck do
    url "https://pecl.php.net/rest/r/vips/allreleases.xml"
    regex(/<v>(\d+\.\d+\.\d+(?:\.\d+)?)(?=<)/i)
  end

  bottle do
    root_url "https://ghcr.io/v2/shivammathur/extensions"
    manifest_sha256 "638ca6b7083b4e87695a8ef2fe1e39810777936db91cab8ae11b09f7530912e9"
    sha256 cellar: :any, arm64_golden_gate: "bbc84f1b12a09af4eee70485558bf8a63eba3049a53f6f10a54287c690b8751d"
    sha256 cellar: :any, arm64_tahoe:       "e0e579627d95731e82bf0cac5fc1b56379941be6c0c1bb5593b351701fa26d69"
    sha256 cellar: :any, arm64_sequoia:     "2af220c80f84dacbea884e8b552edfe90e3551b73b8fe2382ad8372b4b840595"
    sha256 cellar: :any, arm64_linux:       "e8c87ae83e58d32bb1f3d5462527e44452c5d3a2ae099b7352ca3210e6169b42"
    sha256 cellar: :any, x86_64_linux:      "6d077219a433a3616c9be59dfa5d1bdafc8196046eab1378867b55fcf2c7550f"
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
