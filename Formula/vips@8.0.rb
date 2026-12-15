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
  revision 3
  head "https://github.com/libvips/php-vips-ext.git", branch: "master"
  license "MIT"

  livecheck do
    url "https://pecl.php.net/rest/r/vips/allreleases.xml"
    regex(/<v>(\d+\.\d+\.\d+(?:\.\d+)?)(?=<)/i)
  end

  bottle do
    root_url "https://ghcr.io/v2/shivammathur/extensions"
    manifest_sha256 "a78e4839e777616ec0f16e9b5d49e99cf8c8a674aec53dd16d9493d7d8b701d7"
    sha256 cellar: :any, arm64_golden_gate: "8df77e47fd988bc41ad3ab822848d9a7be04a7a1c7a3da8b629d960ee1cd6d6e"
    sha256 cellar: :any, arm64_tahoe:       "1e9efb36977b5cbeca271dbbead518cd31b20265cf18b28a67ebf49ffc9158f6"
    sha256 cellar: :any, arm64_sequoia:     "db4a1173670868e56e6b481e13eb827a2e0245b5a21586b3b060466ccd4ebed9"
    sha256 cellar: :any, arm64_linux:       "c3cf06389865cf122ca31bc5dad193dfa4c2671ff6ecdfafc4138c2047a598fd"
    sha256 cellar: :any, x86_64_linux:      "22689ac8e6e90d8adec86911379fba8482fb0dbb7311fd2fb577f5d39a4da994"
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
