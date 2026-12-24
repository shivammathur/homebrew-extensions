# typed: true
# frozen_string_literal: true

require File.expand_path("../Abstract/abstract-php-extension", __dir__)

# Class for Interbase Extension
class InterbaseAT72 < AbstractPhpExtension
  env :std

  bottle do
    root_url "https://ghcr.io/v2/shivammathur/extensions"
    rebuild 8
    manifest_sha256 "7fd33cd2f1d104a05ebb70227d389d912f26e94ac60cbb7bf0595b34a372b7e1"
    sha256 cellar: :any, arm64_golden_gate: "c54a11dfcf283d8d27ee6f73d4844b287a10fe8decb5f1b8aee3f996899ac09d"
    sha256 cellar: :any, arm64_tahoe:       "eecf16d7c9fc78e182ebde79cbe1b77a781e471519594ea803cf4066444b0ece"
    sha256 cellar: :any, arm64_sequoia:     "41560bafec6b6cebceb7e0a12027e5a94b162866aa1fbcdc83d76bbc290c939b"
    sha256 cellar: :any, arm64_linux:       "63dffbe5cf4e6d5120b9a5724978c168afa5528ecffd34c232f57f772756db47"
    sha256 cellar: :any, x86_64_linux:      "b457e3b5d753ef45a2f9e26495c2ca784274f73b1d886218840b7cbc5a1e810d"
  end
  init
  desc "Interbase (Firebird) PHP extension"
  homepage "https://github.com/php/php-src"
  url "https://github.com/shivammathur/php-src-backports/archive/755b6d483efc536507f6b7feffaa9c1669782913.tar.gz"
  version "7.2.34"
  sha256 "bac41682100f5e6070fbf36321b6b1b6e96086ece0458844640f15d3617ed929"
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
