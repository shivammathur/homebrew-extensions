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
    rebuild 5
    manifest_sha256 "1baa979a4a58646b3ec0e66cebfd7a7b093431b49426e50ed971e24d53538ac5"
    sha256 cellar: :any, arm64_golden_gate: "e4eac67ed899ac963d54f84dd5cdd76e5672d0057e130f61ca2d4b151678cff6"
    sha256 cellar: :any, arm64_tahoe:       "71ca2d25cbece5614c6a61f3252b0c22ede513a6b1d5e9da170c5e78c0b6095d"
    sha256 cellar: :any, arm64_sequoia:     "e717cb37371d62ca8e71a33814cbae3e2062ef26fa46ec5e02581db1a38987b4"
    sha256 cellar: :any, arm64_linux:       "a927e8ee7bf1f8ebe0e477db786c46d79007a501ac30e0af7c994457912ae948"
    sha256 cellar: :any, x86_64_linux:      "8aed7407aa6a77efb3be01bdabddaaa821ff59caa0fb74a961ca77b0a0c51656"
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
