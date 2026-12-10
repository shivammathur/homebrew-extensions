# typed: true
# frozen_string_literal: true

require File.expand_path("../Abstract/abstract-php-extension", __dir__)

# Class for Pdo Firebird Extension
class PdoFirebirdAT87 < AbstractPhpExtension
  init
  desc "PDO Firebird PHP extension"
  homepage "https://github.com/php/php-src"
  url "https://github.com/php/php-src/archive/f549e5bbc6fc3c0d6922e18d55bb3fb8c20e6db7.tar.gz?commit=f549e5bbc6fc3c0d6922e18d55bb3fb8c20e6db7"
  version "8.7.0"
  sha256 "895613390390fcc7c6f6effce4017008360de9ea191bf4af940584dd4f43889a"
  revision 2
  head "https://github.com/php/php-src.git", branch: "master"
  license "PHP-3.01"

  bottle do
    root_url "https://ghcr.io/v2/shivammathur/extensions"
    rebuild 4
    manifest_sha256 "b1e847605c1a4dcccd1f8aeda4536bb34eddc05b65ac55dac824b1fadda64a5e"
    sha256 cellar: :any, arm64_golden_gate: "9ddc3226257a3ff7247942420ea82c44e356345c1f3eab915eb0933c0fa1e483"
    sha256 cellar: :any, arm64_tahoe:       "21edaa799ab4867afd362de8847e0e232f43a78f30006bca051a3789b9cdf1d4"
    sha256 cellar: :any, arm64_sequoia:     "dfa720527de65b831425ce55df2c1bd96495bebb5c76b265a4d949fc7643abb9"
    sha256 cellar: :any, arm64_linux:       "f7c5072e0509c96fea2d6caad12215e834f19d72fbefb10bd632fed3a497a38a"
    sha256 cellar: :any, x86_64_linux:      "b520ca8841fb730b3d1ca1b9f03f05ad98e5a75421c8156be3b611e2ab433cc7"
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
