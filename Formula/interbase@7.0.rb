# typed: true
# frozen_string_literal: true

require File.expand_path("../Abstract/abstract-php-extension", __dir__)

# Class for Interbase Extension
class InterbaseAT70 < AbstractPhpExtension
  env :std

  bottle do
    root_url "https://ghcr.io/v2/shivammathur/extensions"
    rebuild 7
    manifest_sha256 "42d84563bd9b7ce0a46cb3b439794557648d7cbed0ed5672afddd283e566124e"
    sha256 cellar: :any, arm64_golden_gate: "ae844703004e27892735fc46aa5374f55d2d85a70349b30e335b3446484ff9c8"
    sha256 cellar: :any, arm64_tahoe:       "9fa6e6519286b339cc674de946da11a978ddce7562a558324341865e5291bdd7"
    sha256 cellar: :any, arm64_sequoia:     "12ccee97583f163427abf9b41f6f3f697340bf8166891aface02b797f24a459f"
    sha256 cellar: :any, arm64_linux:       "998a155d6ca83d4a895bce2c75ff8eea5067ee94fa7403c26832847d960f6c64"
    sha256 cellar: :any, x86_64_linux:      "858133d8dc9682e3168fead0640564ea4599f41883025ad0c4edc8e3c6d7c754"
  end
  init
  desc "Interbase (Firebird) PHP extension"
  homepage "https://github.com/php/php-src"
  url "https://github.com/shivammathur/php-src-backports/archive/a77ca9178c2ab613e3503ca9cf42327fa737b040.tar.gz"
  version "7.0.33"
  sha256 "a54d091ca0b5959b52ae330fc2a27e5563c772fe172ca4c582e572c67917b158"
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
