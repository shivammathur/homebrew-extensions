# typed: true
# frozen_string_literal: true

require File.expand_path("../Abstract/abstract-php-extension", __dir__)

# Class for Vips Extension
class VipsAT71 < AbstractPhpExtension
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
    manifest_sha256 "9c4e40b27fdf232d11a72e0024b239c2ce7c87ffa5bbf678a5801501a28301b2"
    sha256 cellar: :any, arm64_golden_gate: "c28d3c82613b11915399140d7a42294c213e981fb15d2eceeae400bea838537c"
    sha256 cellar: :any, arm64_tahoe:       "7d6e2867baa2ac1ce9ab17c5ce08382508a3d93c04b51ff104867cc1145d9b38"
    sha256 cellar: :any, arm64_sequoia:     "4ba3fa45a0fc66ccb2f902f07e51ee08a31d96fe3b70a14531675f8325134ba0"
    sha256 cellar: :any, arm64_linux:       "e6de8daf91026ccf7d3f4d304bff6b029a0171fdec06ff3f380708414744bceb"
    sha256 cellar: :any, x86_64_linux:      "cbaae02d976626ad24988f62d80325e0d99489aa6c61e557a8c6b82352fd32eb"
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
