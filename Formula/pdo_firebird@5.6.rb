# typed: true
# frozen_string_literal: true

require File.expand_path("../Abstract/abstract-php-extension", __dir__)

# Class for Pdo Firebird Extension
class PdoFirebirdAT56 < AbstractPhpExtension
  init
  desc "PDO Firebird PHP extension"
  homepage "https://github.com/php/php-src"
  url "https://github.com/shivammathur/php-src-backports/archive/04fbf9492ad4e7f443392f7a69622af95e3f1188.tar.gz"
  version "5.6.40"
  sha256 "35083c568742a97aaf77aeed8f7d1934ab79aa4d66f0c1ccaff0cccad3a47499"
  license "PHP-3.01"

  bottle do
    root_url "https://ghcr.io/v2/shivammathur/extensions"
    rebuild 6
    manifest_sha256 "b797e275f9923cdc2ebd96a315dfbae5d17beeff46c2827682a64f9a2b26e708"
    sha256 cellar: :any, arm64_golden_gate: "5d34fdd3212fea7f056bc928d176ebf477264675412b769e2e1f0e655d88eb2e"
    sha256 cellar: :any, arm64_tahoe:       "c2052a9cf4aa001986b13de2edfe51f41abf53818dab1129eb5137fdceb1589d"
    sha256 cellar: :any, arm64_sequoia:     "100040d138169fb1ba1f6749b9cb3dee11a7306aca52412d09c8de6a34ae3c67"
    sha256 cellar: :any, arm64_linux:       "c0c882e78a5ed92fa39eef5c6771efa3673aef4af7b2d1334685c50e925bc6ba"
    sha256 cellar: :any, x86_64_linux:      "773e148c5c25e9ca8c9a95f684b015a480b7b2ca4de838f106fc97d6b024bdf1"
  end

  depends_on "shivammathur/extensions/firebird-client@3"

  def install
    fb_prefix = Utils::Path.formula_opt_prefix("shivammathur/extensions/firebird-client@3")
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
