# typed: true
# frozen_string_literal: true

require File.expand_path("../Abstract/abstract-php-extension", __dir__)

# Class for Pdo Firebird Extension
class PdoFirebirdAT87 < AbstractPhpExtension
  init
  desc "PDO Firebird PHP extension"
  homepage "https://github.com/php/php-src"
  url "https://github.com/php/php-src/archive/edd91feb0391db117dd1082645c02f6ba548f308.tar.gz?commit=edd91feb0391db117dd1082645c02f6ba548f308"
  version "8.7.0"
  sha256 "ce5ea9787ab4eb2617fe245aea983a6fdc6e7a69713497d55c4d41e25c971693"
  revision 2
  head "https://github.com/php/php-src.git", branch: "master"
  license "PHP-3.01"

  bottle do
    root_url "https://ghcr.io/v2/shivammathur/extensions"
    rebuild 3
    manifest_sha256 "d50090d0e7f5aa280397a706288288ab2b70629fbf97dcb4d30ff0e7dc3dc5f0"
    sha256 cellar: :any, arm64_golden_gate: "dda517a46c74cd12944fbead268e252487551fff2e5cbe1dd22a4cd6b0aa53ef"
    sha256 cellar: :any, arm64_tahoe:       "5ccabe3ce3f1d90a0d4c70e691981ac681a17d9a9c08f1fb61dfe9fb29eb2be8"
    sha256 cellar: :any, arm64_sequoia:     "28ee09ca487a479ab8c31304b8425f3a11621d03f38e898da604dcb4e4e673e3"
    sha256 cellar: :any, arm64_linux:       "a7f2785d13364ca6fc2c3358d0a1215634ae1347634114083e283c65226d672a"
    sha256 cellar: :any, x86_64_linux:      "a046562cc2792da842a2093d7f8021c82f9e70aa3886b4f96f55f6567093fe21"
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
