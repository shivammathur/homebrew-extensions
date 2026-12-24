# typed: true
# frozen_string_literal: true

require File.expand_path("../Abstract/abstract-php-extension", __dir__)

# Class for Pdo Firebird Extension
class PdoFirebirdAT71 < AbstractPhpExtension
  init
  desc "PDO Firebird PHP extension"
  homepage "https://github.com/php/php-src"
  url "https://github.com/shivammathur/php-src-backports/archive/751a652c6ab96a2a6df14c7061c1a9e4bead307a.tar.gz"
  version "7.1.33"
  sha256 "0962261b8492bd6fa184c666b576e15bafa755bd421778b58260c68959f89864"
  license "PHP-3.01"

  bottle do
    root_url "https://ghcr.io/v2/shivammathur/extensions"
    rebuild 8
    manifest_sha256 "45a1e28da535b8dfe4c3551f9fa3707742e65da0c71aca4f08a9137734ab6912"
    sha256 cellar: :any, arm64_golden_gate: "7e4e2d484e361d3cac1a606d459c34908d662482865a26865f2cdd7770ba2830"
    sha256 cellar: :any, arm64_tahoe:       "c4b18fc752c975c56ffbf7931b113a5a3e34a8922ae23ee77fd20609c183edb2"
    sha256 cellar: :any, arm64_sequoia:     "228ff2ba6382982b69d71990a6cf0bda63bf3cc12009af15a4ff0d9c017f8c1a"
    sha256 cellar: :any, arm64_linux:       "a4f54ef426987dbaec4d24e80b653a51295654bd1c3d718262ebefc78c43b875"
    sha256 cellar: :any, x86_64_linux:      "bdda08cc05b4676c2af4c3b99b2276d6b9026fe3c6c86d3bee3385554c5cc76d"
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
