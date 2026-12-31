# typed: true
# frozen_string_literal: true

require File.expand_path("../Abstract/abstract-php-extension", __dir__)

# Class for Gmagick Extension
class GmagickAT87 < AbstractPhpExtension
  init
  desc "Gmagick PHP extension"
  homepage "https://github.com/vitoc/gmagick"
  url "https://pecl.php.net/get/gmagick-2.0.6RC1.tgz"
  sha256 "350cb71a4fbd58e037c7182cafa14e6f6df952126869205918fcc9ec5798e2fa"
  revision 3
  head "https://github.com/vitoc/gmagick.git", branch: "master"
  license "PHP-3.01"

  livecheck do
    url "https://pecl.php.net/rest/r/gmagick/allreleases.xml"
    regex(/<v>(\d+\.\d+(?:\.\d+)?(?:RC\d+)?)(?=<)/i)
  end

  bottle do
    root_url "https://ghcr.io/v2/shivammathur/extensions"
    manifest_sha256 "a2f1274340f6e4ff51bd4d9a54c7e058c41c7d3ab2592d85c0d86a458be992c1"
    sha256 cellar: :any, arm64_golden_gate: "c705edbf68ce9f30e8ed72b7952f59e24ac0de87819fb617468703de73b8d626"
    sha256 cellar: :any, arm64_tahoe:       "aa13df3a80b6be08903037c5ef885ffe6aa89bf894dc708921e043e987c51bda"
    sha256 cellar: :any, arm64_sequoia:     "acfd06e7ceec7be392ba7b5de44fdf29d0fe59ef0a63d810beb2aca560c2b3c6"
    sha256 cellar: :any, arm64_linux:       "9674a8027ea0d6c90cb9cc21f549bfe36af1c83d1d3d6c4e0451b012dba856ae"
    sha256 cellar: :any, x86_64_linux:      "bcd4a360356e7584d897dbd415fc763fc89b6341d990ef1f2803df7a3567a1e9"
  end

  conflicts_with "imagick@8.7",
because: "both provide PHP image processing extensions and should not be loaded together"

  depends_on "freetype"
  depends_on "graphicsmagick"
  depends_on "libtool"
  depends_on "little-cms2"

  def install
    args = %W[
      --with-gmagick=#{Utils::Path.formula_opt_prefix("graphicsmagick")}
    ]
    Dir.chdir "gmagick-#{version}"
    inreplace %w[gmagick.c php_gmagick_macros.h], "XtOffsetOf", "offsetof"
    safe_phpize
    inreplace "gmagick.c", "zend_exception_get_default()", "zend_ce_exception"
    system "./configure", "--prefix=#{prefix}", phpconfig, *args
    system "make"
    prefix.install "modules/#{extension}.so"
    write_config_file
  end
end
