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
  revision 4
  head "https://github.com/libvips/php-vips-ext.git", branch: "master"
  license "MIT"

  livecheck do
    url "https://pecl.php.net/rest/r/vips/allreleases.xml"
    regex(/<v>(\d+\.\d+\.\d+(?:\.\d+)?)(?=<)/i)
  end

  bottle do
    root_url "https://ghcr.io/v2/shivammathur/extensions"
    manifest_sha256 "398ecdd7d3bcfdda8470ad3944ed7a6fedf4a2700461a4b13650a6d64f6357df"
    sha256 cellar: :any, arm64_golden_gate: "1b2ea6b3e4bc06a53dfeca62c67044ab8b6a6ff422c700edb29c094b2675e5c1"
    sha256 cellar: :any, arm64_tahoe:       "1e8d507f09c48507e8f2bbd7035bf522373419ee48589c29f4d1d1c294c59b9e"
    sha256 cellar: :any, arm64_sequoia:     "4e07618cebb0d8cc8a98207cb5ec8be83e16e8af757ece7abc7b871d8ba282df"
    sha256 cellar: :any, arm64_linux:       "618bb67b38f84ed1db475442569df138d2b67179d08dd34295a2113ef6868f0f"
    sha256 cellar: :any, x86_64_linux:      "ed148f95387356d2989ff352448d5b9739d3d190fc8c59926528946cdc081f2a"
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
