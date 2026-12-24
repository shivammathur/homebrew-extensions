# typed: true
# frozen_string_literal: true

require File.expand_path("../Abstract/abstract-php-extension", __dir__)

# Class for Pdo Firebird Extension
class PdoFirebirdAT80 < AbstractPhpExtension
  init
  desc "PDO Firebird PHP extension"
  homepage "https://github.com/php/php-src"
  url "https://github.com/shivammathur/php-src-backports/archive/27964b7474b63884b8c73239feefb6076919c9b8.tar.gz"
  version "8.0.30"
  sha256 "4a0ab4cd5c71d8717f929781cb96903ded9999ec9d7d719d3dcfd3b70602a2ab"
  license "PHP-3.01"

  bottle do
    root_url "https://ghcr.io/v2/shivammathur/extensions"
    rebuild 8
    manifest_sha256 "5c26fe3e8a897f286ae97bc5db3568dbc34797be29d893c406ba122d7455013d"
    sha256 cellar: :any, arm64_golden_gate: "e1800fae4ecffb6bb209f63d329445017ed96d940f4f315c5d09b5a9c87a2f6b"
    sha256 cellar: :any, arm64_tahoe:       "5ac7081da7f5557407613bee4ca411bbd127aee5101017cbc4db918d20b8f07a"
    sha256 cellar: :any, arm64_sequoia:     "192425d38c5e9c89c3f41a2660ca15d89665347e8f41fdfb9abb427322c79ec8"
    sha256 cellar: :any, arm64_linux:       "0290e6daf05cfc5dc6ea864b13f492cd86c514b8b32c680e6d91a4da8ad614f1"
    sha256 cellar: :any, x86_64_linux:      "3c62c8ddea799a0c8cb860b6b0215b555ab90b5087d59a5cef913a0ef076618c"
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
