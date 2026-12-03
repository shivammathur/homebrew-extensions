# typed: true
# frozen_string_literal: true

require File.expand_path("../Abstract/abstract-php-extension", __dir__)

# Class for Xdebug Extension
class XdebugAT86 < AbstractPhpExtension
  init
  desc "Xdebug PHP extension"
  homepage "https://github.com/xdebug/xdebug"
  url "https://github.com/xdebug/xdebug/archive/5e19866c1766e38c527f9f94faa170370dc4209f.tar.gz"
  sha256 "a11d140cb67da8920df0a063c4d77b893b71b0195bb96f871c5f5915e0544ec8"
  version "3.6.0alpha1"
  head "https://github.com/xdebug/xdebug.git", branch: "master"
  license "PHP-3.0"

  bottle do
    root_url "https://ghcr.io/v2/shivammathur/extensions"
    manifest_sha256 "32dc472f84f4808b0b2ca4a5982f5f1a858630ddd631bd857b533da34ee01349"
    sha256 arm64_golden_gate: "53f89ed660c038edbdc020c19e51652322f5c2962fbaf49493184e67f51e3584"
    sha256 arm64_tahoe:       "90eefbdd7267cc626cf30e7aba550733019e09691dc1fbd66024dd4251daf46e"
    sha256 arm64_sequoia:     "e65918e5a4dad7c909a1484ba89cde40ec8ce3aff3ad3778125c324972879fca"
    sha256 arm64_linux:       "adedd302982673e19de48f25ead0a795b71dfb6fbbd6d50f71467219092d1446"
    sha256 x86_64_linux:      "920f6fb9cded2d184a3458492f1662b45a79ce199bab6fcd1885eab5f28094fc"
  end

  on_linux do
    depends_on "zlib-ng-compat"
  end

  def install
    inreplace "src/develop/stack.c" do |s|
      s.gsub! "INI_STR((char*) ", "zend_ini_string_literal("
    end
    safe_phpize
    system "./configure", "--prefix=#{prefix}", phpconfig, "--enable-xdebug"
    system "make"
    prefix.install "modules/#{extension}.so"
    write_config_file
  end
end
