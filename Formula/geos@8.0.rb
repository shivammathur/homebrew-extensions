# typed: true
# frozen_string_literal: true

require File.expand_path("../Abstract/abstract-php-extension", __dir__)

# Class for Geos Extension
class GeosAT80 < AbstractPhpExtension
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
    manifest_sha256 "07a8efa11770d11fc796fca9280e4f94dc9eea14439cdff1170c6e9080b11b73"
    sha256 cellar: :any, arm64_golden_gate: "a1eb91779aa58833a56c45e076ba68a1adf765189f94af8d4df48e6bef93a3a1"
    sha256 cellar: :any, arm64_tahoe:       "57d6a5510c82d82f146037ed13bbf06cf07241339508f42a2040e7d6aa8ccc06"
    sha256 cellar: :any, arm64_sequoia:     "3de4e7480cd44c07a810bd4e8568096cdc4db4442b3e0d02f06e138a8ffee868"
    sha256 cellar: :any, arm64_linux:       "39d2a726896e7fb21ee84ff483f63dbea01c9b96bf1c944c0b2e86dfcd782ab6"
    sha256 cellar: :any, x86_64_linux:      "f71531d25e3c4804036b38b8fa7b069a348d1e20d4b0fa2a75dfd03de9cada75"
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
