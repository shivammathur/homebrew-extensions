# typed: true
# frozen_string_literal: true

require File.expand_path("../Abstract/abstract-php-extension", __dir__)

# Class for Excimer Extension
class ExcimerAT87 < AbstractPhpExtension
  init
  desc "Excimer PHP extension"
  homepage "https://www.mediawiki.org/wiki/Excimer"
  url "https://pecl.php.net/get/excimer-1.2.6.tgz"
  sha256 "7b5fe1f68f2b1a62bd0394d4bf165eafe6b7ceb3fc20ab885e733d356db0d034"
  license "Apache-2.0"
  revision 3

  livecheck do
    url "https://pecl.php.net/rest/r/excimer/allreleases.xml"
    regex(/<v>(\d+\.\d+\.\d+(?:\.\d+)?)(?=<)/i)
  end

  bottle do
    root_url "https://ghcr.io/v2/shivammathur/extensions"
    manifest_sha256 "5bd71f691705897fd2cc27a1a44db239e4b1f895988fc59719be91e42ad2c407"
    sha256 cellar: :any_skip_relocation, arm64_golden_gate: "58e12a32212df9878ab1ac9a3ddd5842d43dcc4deadea9d29734458c6e19a106"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:       "d576fa978cbdc1bde986f35fd513fcebd04e37742f9c2ca0475dabd9bfc42cb3"
    sha256 cellar: :any_skip_relocation, arm64_sequoia:     "7548f52babe69f33163ba3bd17ca8d4c184ee969d78a782ea95dc05dbc95127c"
    sha256 cellar: :any,                 arm64_linux:       "4a8ed54248221044f22ed6c2d0bc88ce636b5d548196952a906d75bccb2f139a"
    sha256 cellar: :any,                 x86_64_linux:      "969e0f1e56992ca9bd694dd786d19bf5a4769631588d4402e49536790ea51b29"
  end

  def install
    Dir.chdir "excimer-#{version}"
    inreplace "excimer.c", "INI_INT(", "zend_ini_long_literal("
    inreplace "excimer.c", "XtOffsetOf", "offsetof"
    inreplace "excimer_timer.h", "zend_atomic_bool", "atomic_bool"
    inreplace "excimer_timer.c", "zend_atomic_bool_store", "atomic_store"
    safe_phpize
    system "./configure", "--prefix=#{prefix}", phpconfig, "--enable-excimer"
    system "make"
    prefix.install "modules/#{extension}.so"
    write_config_file
    add_include_files
  end
end
