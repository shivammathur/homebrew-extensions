# typed: true
# frozen_string_literal: true

require File.expand_path("../Abstract/abstract-php-extension", __dir__)

# Class for Geos Extension
class GeosAT74 < AbstractPhpExtension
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
    manifest_sha256 "1c3ef01f02775639222e64e5d64e43e5e9fb0797edc6f0657abcc556d247764a"
    sha256 cellar: :any, arm64_golden_gate: "3687205927023eaf555e54542e052bc39abf9ed2e4571a46fa266591305095d8"
    sha256 cellar: :any, arm64_tahoe:       "e5b090e0589072fb23d473d622ce394b75ccb797bd0c367121525879befccb0b"
    sha256 cellar: :any, arm64_sequoia:     "f6feaa6101a0c30afd99d9f894c5addfbb587aec0bd22a8ea0cf5ff795230fd0"
    sha256 cellar: :any, arm64_linux:       "06d0aa1bffdcea3722c0895ab6e7b6cff7788189878dcdd78678ed0762a0423b"
    sha256 cellar: :any, x86_64_linux:      "aef79c701752da93377ec25c07181d5766f5f0837722f1011768657f2d91ed83"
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
