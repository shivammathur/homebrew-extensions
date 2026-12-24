# typed: true
# frozen_string_literal: true

require File.expand_path("../Abstract/abstract-php-extension", __dir__)

# Class for Interbase Extension
class InterbaseAT56 < AbstractPhpExtension
  env :std

  bottle do
    root_url "https://ghcr.io/v2/shivammathur/extensions"
    rebuild 6
    manifest_sha256 "393083b1e6263d111e193960a3e3fd53a3548da863a57b12acfb4b0bb550aca6"
    sha256 cellar: :any, arm64_golden_gate: "4247e05f35bd379526c7fdafe995741e1416e239936f897cd723794a950e97fc"
    sha256 cellar: :any, arm64_tahoe:       "cc225825b590e052c937ab6dfdc60d5be96dce6490995db301fc572133eee8e7"
    sha256 cellar: :any, arm64_sequoia:     "1f10a979b21f28ab8b1fe94df749097c270e386ac10cf5e7ff82b62a47390685"
    sha256 cellar: :any, arm64_linux:       "89dcf5073d8427562959549e122f060fc233ee5d57f920cc2c48da13fa1e2323"
    sha256 cellar: :any, x86_64_linux:      "24b4ed103e894fa1c0a5c64ea834edb02731d2b9caeb466c679b7c194e2e362f"
  end
  init
  desc "Interbase (Firebird) PHP extension"
  homepage "https://github.com/php/php-src"
  url "https://github.com/shivammathur/php-src-backports/archive/04fbf9492ad4e7f443392f7a69622af95e3f1188.tar.gz"
  version "5.6.40"
  sha256 "35083c568742a97aaf77aeed8f7d1934ab79aa4d66f0c1ccaff0cccad3a47499"
  license "PHP-3.01"

  depends_on "shivammathur/extensions/firebird-client@3"

  def install
    fb_prefix = Utils::Path.formula_opt_prefix("shivammathur/extensions/firebird-client@3")
    args = %W[
      --with-interbase=shared,#{fb_prefix}
    ]
    Dir.chdir buildpath/"ext/interbase" do
      safe_phpize
      ENV.append "CFLAGS", "-Wno-int-conversion"
      ENV.append "CFLAGS", "-Wno-incompatible-pointer-types"
      system "./configure", "--prefix=#{prefix}", phpconfig, *args
      system "make"
      prefix.install "modules/#{extension}.so"
      write_config_file
      add_include_files
    end
  end
end
