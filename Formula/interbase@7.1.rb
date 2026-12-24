# typed: true
# frozen_string_literal: true

require File.expand_path("../Abstract/abstract-php-extension", __dir__)

# Class for Interbase Extension
class InterbaseAT71 < AbstractPhpExtension
  env :std

  bottle do
    root_url "https://ghcr.io/v2/shivammathur/extensions"
    rebuild 8
    manifest_sha256 "08e057a56f02f1c48c1b941ab2fa5846496cdcc61fd5668806690977222c44f9"
    sha256 cellar: :any, arm64_golden_gate: "204bd90b8cfc108d9564b1336c61bee2dc88c48dfd9c053064518e8c470a1574"
    sha256 cellar: :any, arm64_tahoe:       "a75916c39ba40611252a5a29e824b5efe9a357f6d2d3b290ae2b71ea9047d27b"
    sha256 cellar: :any, arm64_sequoia:     "98daa6a8b40960728c1d7b186bab0393da40ab43c857b3afe9907f976c52f962"
    sha256 cellar: :any, arm64_linux:       "57d87eb9af0d2f26dd0d03c4c77c9ef73d421a1d8d1dae887d95377d82945c9b"
    sha256 cellar: :any, x86_64_linux:      "4d1df7c81a4e04eb7963415b18e8124d4190322b8805ded68911543d6bedba1f"
  end
  init
  desc "Interbase (Firebird) PHP extension"
  homepage "https://github.com/php/php-src"
  url "https://github.com/shivammathur/php-src-backports/archive/751a652c6ab96a2a6df14c7061c1a9e4bead307a.tar.gz"
  version "7.1.33"
  sha256 "0962261b8492bd6fa184c666b576e15bafa755bd421778b58260c68959f89864"
  license "PHP-3.01"

  depends_on "shivammathur/extensions/firebird-client@3"

  def install
    fb_prefix = Utils::Path.formula_opt_prefix("shivammathur/extensions/firebird-client@3")
    args = %W[
      --with-interbase=shared,#{fb_prefix}
    ]
    Dir.chdir buildpath/"ext/interbase" do
      safe_phpize
      system "./configure", "--prefix=#{prefix}", phpconfig, *args
      system "make"
      prefix.install "modules/#{extension}.so"
      write_config_file
      add_include_files
    end
  end
end
