# typed: true
# frozen_string_literal: true

require File.expand_path("../Abstract/abstract-php-extension", __dir__)

# Class for Vips Extension
class VipsAT84 < AbstractPhpExtension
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
    manifest_sha256 "db4ef40c55b06d5da4cb44a191aba33345ff028d08256ee9202e1342f6a3d3a5"
    sha256 cellar: :any, arm64_golden_gate: "7fb40caad151f13a0665cf6d3a4670cdc0c5a7b1bdbd5ddccff5fa4f447d73f3"
    sha256 cellar: :any, arm64_tahoe:       "6941d07c00ede53ec59b5df58390c89dafea8a8252aa6ce9ac9947c92e2a3001"
    sha256 cellar: :any, arm64_sequoia:     "88b616a00b2a69fbfe92a9c4324bdac5ebfaf9812eb66bccded02d5b204387b0"
    sha256 cellar: :any, arm64_linux:       "cbeb6ec9ae4ee4f77ebc28bc1f7c45b18930a216a5187ae7f01f21befe222392"
    sha256 cellar: :any, x86_64_linux:      "cd66886993daa7120fcdf8f1b25d3eff5c470bf041557a1af8b0336cc79351e4"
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
