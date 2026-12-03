# typed: true
# frozen_string_literal: true

require File.expand_path("../Abstract/abstract-php-extension", __dir__)

# Class for Geos Extension
class GeosAT70 < AbstractPhpExtension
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
    manifest_sha256 "a2638fc31cada514dccb21e56735e9bd07d2bb6f14a2d67beabc8adb08be6910"
    sha256 cellar: :any, arm64_golden_gate: "584ff3b0ed7d39dceed2c3a980b6c0b86cf813e8e9fe9a6833b40b560939c220"
    sha256 cellar: :any, arm64_tahoe:       "1a5f5002f071e4af2c5229e7978b5ca428c098a247f3b6ed3ccce053506cdfcb"
    sha256 cellar: :any, arm64_sequoia:     "024954428ee111800364f9118ad393522de504fd4f20dc0236697c76db6c18b7"
    sha256 cellar: :any, arm64_linux:       "ae8be5c082e6f935e1333ff1fe3437532765f23cf0c78ef02b0047e1ce64846c"
    sha256 cellar: :any, x86_64_linux:      "fb505d0a99ecfbca105ba085b65e4523113e0dcfc1cf2afcc802a803865f07bb"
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
