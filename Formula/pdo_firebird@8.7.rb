# typed: true
# frozen_string_literal: true

require File.expand_path("../Abstract/abstract-php-extension", __dir__)

# Class for Pdo Firebird Extension
class PdoFirebirdAT87 < AbstractPhpExtension
  init
  desc "PDO Firebird PHP extension"
  homepage "https://github.com/php/php-src"
  url "https://github.com/php/php-src/archive/8cbf807a2972ece797a9bfae6f2f80e7798482c0.tar.gz?commit=8cbf807a2972ece797a9bfae6f2f80e7798482c0"
  version "8.7.0"
  sha256 "40cd591354429966f96f18df9f4071acec42ad7c5de6030134b404fa4e7313fb"
  revision 2
  head "https://github.com/php/php-src.git", branch: "master"
  license "PHP-3.01"

  bottle do
    root_url "https://ghcr.io/v2/shivammathur/extensions"
    rebuild 6
    manifest_sha256 "58b794d5f3bb22a6f5e90a52b549cb2f2ce33bc0f5e6d4fc324bdf834b13f758"
    sha256 cellar: :any, arm64_golden_gate: "49e4b2f7c29570836af874552da311973092179fb15acc4268c92086690cc1a7"
    sha256 cellar: :any, arm64_tahoe:       "8c16f39d0886b918ed3920d84380d903f948256db01861adef0955d04a0fb346"
    sha256 cellar: :any, arm64_sequoia:     "08b41ff82aa0d53e1e12916362134a209cd49656ab77fa498162cb1057027cb0"
    sha256 cellar: :any, arm64_linux:       "d59b7c85172100a3208b2458eadcfc62609f58b416c9276e29208ae83144e8ee"
    sha256 cellar: :any, x86_64_linux:      "caf0614b3c3019c4b76e6a429c2cbdc3574895a94220626c33b23017c86baa5f"
  end

  depends_on "shivammathur/extensions/firebird-client"

  def install
    fb_prefix = Utils::Path.formula_opt_prefix("shivammathur/extensions/firebird-client")
    args = %W[
      --with-pdo-firebird=shared,#{fb_prefix}
    ]
    Dir.chdir buildpath/"ext/pdo_firebird" do
      safe_phpize
      ENV.append "CFLAGS", "-Wno-incompatible-function-pointer-types" if OS.mac?
      system "./configure", "--prefix=#{prefix}", phpconfig, *args
      system "make"
      prefix.install "modules/#{extension}.so"
      write_config_file
      add_include_files
    end
  end
end
