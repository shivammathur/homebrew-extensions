# typed: true
# frozen_string_literal: true

require File.expand_path("../Abstract/abstract-php-extension", __dir__)

# Class for Geos Extension
class GeosAT82 < AbstractPhpExtension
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
    manifest_sha256 "65f417340241baa3acbf18d313d028bb5e593c7b8aebee9913bb85ff3e9868a1"
    sha256 cellar: :any, arm64_golden_gate: "eb812d8222b4e707a467c11d49ab9473f5ec0997b70b9a9f2e21039e46a408e7"
    sha256 cellar: :any, arm64_tahoe:       "3534d1239ca49dea7568dd1cb406bb38e4284f058747bdadbbe377a3f72d39b8"
    sha256 cellar: :any, arm64_sequoia:     "8e02a95bd0bd8687b4c848986be4bcd50be1f36538433bde41847bc60a1f42a5"
    sha256 cellar: :any, arm64_linux:       "7def0f4aa6f099d34db3e704c8ab62ef8a8b15ba404003c72e03f7c86f5e441e"
    sha256 cellar: :any, x86_64_linux:      "a27a1eb1052e264f1e873166b41be38a8c8ad5a5faa8de1338b9387be802bdbd"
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
