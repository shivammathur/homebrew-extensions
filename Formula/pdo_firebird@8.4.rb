# typed: true
# frozen_string_literal: true

require File.expand_path("../Abstract/abstract-php-extension", __dir__)

# Class for Pdo Firebird Extension
class PdoFirebirdAT84 < AbstractPhpExtension
  init
  desc "PDO Firebird PHP extension"
  homepage "https://github.com/php/php-src"
  url "https://www.php.net/distributions/php-8.4.29.tar.xz"
  sha256 "f9b561a9990affaf48d0bec376a6b8c15c3324db0eac178b2a90a31bd285db47"
  head "https://github.com/php/php-src.git", branch: "PHP-8.4"
  license "PHP-3.01"

  livecheck do
    url "https://www.php.net/downloads?source=Y"
    regex(/href=.*?php[._-]v?(8\.4(?:\.\d+)*)\.t/i)
  end

  bottle do
    root_url "https://ghcr.io/v2/shivammathur/extensions"
    manifest_sha256 "d393fe1c524a9c114c040627f3e1168ea3bb72dcc78b50e1d0189f3abaf07a33"
    sha256 cellar: :any, arm64_golden_gate: "28eda75a87838e8f0c502fbfe7a5b1ad5259b29b3410ae479dd4bb4f096989d6"
    sha256 cellar: :any, arm64_tahoe:       "4c9512b5f09d86d056173cbe252aeee46647306a7f70ed6ed3a086de4c84e913"
    sha256 cellar: :any, arm64_sequoia:     "be12f5558c5bd2b8e5929328d14a46f515f27e6fedc4861e10eef73625087087"
    sha256 cellar: :any, arm64_linux:       "90f9f2e482bea1bced48e070390af4a8e561f0dc100e125240a6df86193fb655"
    sha256 cellar: :any, x86_64_linux:      "fb428ebe06458e08d3c1e684ca289377b28d12ec0de81f4feda31a5056fd11e0"
  end

  depends_on "shivammathur/extensions/firebird-client"

  def install
    fb_prefix = Utils::Path.formula_opt_prefix("shivammathur/extensions/firebird-client")
    args = %W[
      --with-pdo-firebird=shared,#{fb_prefix}
    ]
    Dir.chdir buildpath/"ext/pdo_firebird" do
      safe_phpize
      system "./configure", "--prefix=#{prefix}", phpconfig, *args
      system "make"
      prefix.install "modules/#{extension}.so"
      write_config_file
      add_include_files
    end
  end
end
