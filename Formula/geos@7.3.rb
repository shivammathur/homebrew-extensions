# typed: true
# frozen_string_literal: true

require File.expand_path("../Abstract/abstract-php-extension", __dir__)

# Class for Geos Extension
class GeosAT73 < AbstractPhpExtension
  init
  desc "GEOS PHP extension"
  homepage "https://gitea.osgeo.org/geos/php-geos"
  url "https://gitea.osgeo.org/geos/php-geos/archive/e2acd11f404e8b2e589857d1e45dd0637383759f.tar.gz"
  sha256 "e1cf1a907f926c6caeea3b0ae8753d079cb17bff7b5d0b9e913b697234a8a661"
  version "1.0.0"
  revision 2
  head "https://gitea.osgeo.org/geos/php-geos.git", branch: "master"
  license all_of: ["LGPL-2.1-or-later", "MIT"]

  bottle do
    root_url "https://ghcr.io/v2/shivammathur/extensions"
    manifest_sha256 "8e78e6652425053409f502b85ae2db25f2a94864515c252c3efafd0b14aa1a13"
    sha256 cellar: :any, arm64_golden_gate: "5405ac8327a467da71e7dc2da7cc3c1efee39beaa918cdc5b564c8d1ded2dcc6"
    sha256 cellar: :any, arm64_tahoe:       "89b75ddfcaa1ea2ce202f8472519ccdbc531b8c769d5f17df0dd8f44b377dd43"
    sha256 cellar: :any, arm64_sequoia:     "2453bfa6c96ebdd94286277baf09f95630afb9a6ba4abaaf268e7c14edc3e901"
    sha256 cellar: :any, arm64_linux:       "966e963c3caffb6f336cdb9c9f8b6da6184ea4bf4dd5b06704f8b9b0ec23db5d"
    sha256 cellar: :any, x86_64_linux:      "04ce6484f1eb2af3f4f9db46f663ecd6051c70521920c323ca8ed5de6c70599f"
  end

  depends_on "geos"

  def install
    inreplace "php_geos.h", '#define PHP_GEOS_VERSION "0.0"', "#define PHP_GEOS_VERSION \"#{version}\""
    safe_phpize
    system "./configure", "--prefix=#{prefix}", phpconfig, "--enable-geos",
                          "--with-geos-config=#{Utils::Path.formula_opt_bin("geos")}/geos-config"
    system "make"
    prefix.install "modules/#{extension}.so"
    write_config_file
    add_include_files
  end

  test do
    (testpath/"geos.php").write <<~PHP
      <?php
      $reader = new GEOSWKTReader();
      $polygon = $reader->read('POLYGON ((0 0, 2 0, 2 2, 0 2, 0 0))');
      $point = $reader->read('POINT (1 1)');
      $writer = new GEOSWKBWriter();
      $wkbReader = new GEOSWKBReader();
      if (phpversion('geos') !== '#{version}' || !GEOSVersion()
          || $polygon->area() != 4 || !$polygon->contains($point)
          || !$reader->read((string) $polygon)->equals($polygon)
          || !$wkbReader->read($writer->write($polygon))->equals($polygon)
          || abs($point->buffer(1, array('quad_segs' => '1'))->area() - 2) > 0.000001) {
          exit(1);
      }
      try {
          $reader->read('INVALID');
          exit(1);
      } catch (Exception $e) {
          echo "GEOS OK";
      }
    PHP
    assert_equal "GEOS OK", shell_output("#{formula_opt_bin(php_formula)}/php -n " \
                                         "-d extension=#{prefix}/geos.so #{testpath}/geos.php")
  end
end
