# typed: true
# frozen_string_literal: true

require File.expand_path("../Abstract/abstract-php-extension", __dir__)

# Class for Vips Extension
class VipsAT72 < AbstractPhpExtension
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
    manifest_sha256 "2b68e2f7f30d7e9c87f185e25e8ce0b95fb869ed802dd8b5afeeee9557bbfd49"
    sha256 cellar: :any, arm64_golden_gate: "b519ca8f4cefd9b8e1cdc3d89c5377cd5cbd9f7339efe29ed3656270500baf2f"
    sha256 cellar: :any, arm64_tahoe:       "98e5758e6bff8bc10066480175687b60c0cdfd7d4a7b689d00d966b6be49378f"
    sha256 cellar: :any, arm64_sequoia:     "4a88e88b63ba92a43edbbddb5d9540dbafc33f6ca952e8cbe8fdc3c3d16ccf3d"
    sha256 cellar: :any, arm64_linux:       "7d077522bae7d85c203f1ef18d3c4492c0a3047c3d0100f2152dbdc42a7ec3d2"
    sha256 cellar: :any, x86_64_linux:      "02a876c41970293696dc83a7b3e94669cb5ee3335d6c9410f23924c39222db66"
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
