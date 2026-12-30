# typed: true
# frozen_string_literal: true

require File.expand_path("../Abstract/abstract-php-extension", __dir__)

# Class for Vips Extension
class VipsAT80 < AbstractPhpExtension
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
    manifest_sha256 "9d0d956f2f7e1510f71e36543c45ab7fc5d701aab7150548079c8e8617aeffb1"
    sha256 cellar: :any, arm64_golden_gate: "7e188d58eed27f2131108f83736e756a5f6f8d6ea3d9caca09699e1a1b52c956"
    sha256 cellar: :any, arm64_tahoe:       "e4f2f1ed91c2df23a9bb46869eb36423f1da5410e9224cf2ce6ef28cff9f6e14"
    sha256 cellar: :any, arm64_sequoia:     "fbfd856a9a9910f4fc06bb50eb88856f71024e3ab08de995d42aa9e846bf94ef"
    sha256 cellar: :any, arm64_linux:       "9ad3d10a58ad92df49006c94243b74397bd7a8321b8ec2744416d012479c7766"
    sha256 cellar: :any, x86_64_linux:      "c90a9a522604425c4dc34ab8da2c8c57b0fa58958992002f870ca79ad07c44fa"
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
