# typed: true
# frozen_string_literal: true

require File.expand_path("../Abstract/abstract-php-extension", __dir__)

# Class for Pdo Firebird Extension
class PdoFirebirdAT72 < AbstractPhpExtension
  init
  desc "PDO Firebird PHP extension"
  homepage "https://github.com/php/php-src"
  url "https://github.com/shivammathur/php-src-backports/archive/755b6d483efc536507f6b7feffaa9c1669782913.tar.gz"
  version "7.2.34"
  sha256 "bac41682100f5e6070fbf36321b6b1b6e96086ece0458844640f15d3617ed929"
  license "PHP-3.01"

  bottle do
    root_url "https://ghcr.io/v2/shivammathur/extensions"
    rebuild 8
    manifest_sha256 "64afe3e4af1e5bd64c4629afbbeea4910c7bd5337abba223e40f6b4bf7528512"
    sha256 cellar: :any, arm64_golden_gate: "dee1c58eb2bcee47136596b57300d7416d92d95018f669b6b09edea1f2b35274"
    sha256 cellar: :any, arm64_tahoe:       "2c5d0828abb006d949f41c85987ec83231645eb8edbd9155c48b9aa43bb26299"
    sha256 cellar: :any, arm64_sequoia:     "3250926e1664b38debda15a70bfc80dd9ac771792b9e53ec041a48517b11cb8b"
    sha256 cellar: :any, arm64_linux:       "c7a97b7674c0f9ff4c14071a966d2f52020fe500cae6a4bd9640f2e10d826887"
    sha256 cellar: :any, x86_64_linux:      "51881c04bb817c5668a7fc7e94ecab6f08465dc56c41a62b904e9e2387b9a875"
  end

  depends_on "shivammathur/extensions/firebird-client@3"

  def install
    fb_prefix = Utils::Path.formula_opt_prefix("shivammathur/extensions/firebird-client@3")
    args = %W[
      --with-pdo-firebird=shared,#{fb_prefix}
    ]
    Dir.chdir buildpath/"ext/pdo_firebird" do
      safe_phpize
      ENV.append "CFLAGS", "-Wno-incompatible-function-pointer-types"
      system "./configure", "--prefix=#{prefix}", phpconfig, *args
      system "make"
      prefix.install "modules/#{extension}.so"
      write_config_file
      add_include_files
    end
  end
end
