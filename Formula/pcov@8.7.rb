# typed: true
# frozen_string_literal: true

require File.expand_path("../Abstract/abstract-php-extension", __dir__)

# Class for PCOV Extension
class PcovAT87 < AbstractPhpExtension
  init
  desc "PCOV PHP extension"
  homepage "https://github.com/krakjoe/pcov"
  url "https://github.com/krakjoe/pcov/archive/v1.0.12.tar.gz"
  sha256 "fdd07cad8e2ff42f0c9f095d84aeef11dab0fde7a008805f61883cbcb1b3f12b"
  revision 4
  head "https://github.com/krakjoe/pcov.git", branch: "develop"
  license "PHP-3.01"

  livecheck do
    url :stable
    regex(/^v?(\d+(?:\.\d+)+)$/i)
  end

  bottle do
    root_url "https://ghcr.io/v2/shivammathur/extensions"
    manifest_sha256 "c613aebb40c8a908f271a12b67b5e0ef2506f27d95e31de458663323ba76f8ae"
    sha256 cellar: :any_skip_relocation, arm64_golden_gate: "72feb869f288cc782118b2657c84d8063c4ab251ab4e10b1b26ce219eb9eff74"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:       "f5e1421f43bfdea0b7fe8d30bcbea6d29744554db181eb9e7425b0a8010a5b51"
    sha256 cellar: :any_skip_relocation, arm64_sequoia:     "f22dd461e669d459af3ddcc68a6b5fec0caef793ca74033800f207c236726826"
    sha256 cellar: :any,                 arm64_linux:       "62b5b5a0524fd198813256e0b2c8277dd7819b9cdc44a8847494ca2ba744036b"
    sha256 cellar: :any,                 x86_64_linux:      "1255849d268a6d53ba80332d5d08549d14d20352079b2851ceef30c95e5956b6"
  end

  def install
    patch_spl_symbols
    safe_phpize
    inreplace "pcov.c", "0, 0, 0, 0", "0, 0, 0"
    inreplace "pcov.c" do |s|
      s.gsub! "INI_BOOL(", "zend_ini_bool_literal("
      s.gsub! "INI_INT(", "zend_ini_long_literal("
      s.gsub! "INI_STR(", "zend_ini_string_literal("
      s.gsub! "char *directory", "const char *directory"
      s.gsub! "char *exclude", "const char *exclude"
    end
    system "./configure", "--prefix=#{prefix}", phpconfig, "--enable-pcov"
    system "make"
    prefix.install "modules/#{extension}.so"
    write_config_file
  end

  test do
    (testpath/"coverage.php").write <<~'PHP'
      <?php
      \pcov\start();
      $line = __LINE__;
      \pcov\stop();
      if ((\pcov\collect()[__FILE__][$line] ?? 0) !== 1) {
          exit(1);
      }
    PHP
    system "#{formula_opt_bin(php_formula)}/php", "-n", "-d", "extension=#{module_path}", testpath/"coverage.php"
  end
end
