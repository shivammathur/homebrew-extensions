# typed: true
# frozen_string_literal: true

require File.expand_path("../Abstract/abstract-php-extension", __dir__)

# Class for Interbase Extension
class InterbaseAT87 < AbstractPhpExtension
  env :std

  bottle do
    root_url "https://ghcr.io/v2/shivammathur/extensions"
    manifest_sha256 "3ef09d4fc18c66c7c1e6cbce79002b95d06ce5ac78d66de1e54b7fab331eda10"
    sha256 cellar: :any, arm64_golden_gate: "914eb191a8836dc6316a48be6ff1e3e2835a72ba69bf05679af4bf34f499cfe6"
    sha256 cellar: :any, arm64_tahoe:       "80c42195ec4b5441194647606d4f8bb5341b848630c86be69f14d6fdc01b15b9"
    sha256 cellar: :any, arm64_sequoia:     "d2b9f9bd9d44ed5f33278c1c3c4a344b71e66079af4e4b541a3934d2e411515c"
    sha256 cellar: :any, arm64_linux:       "91e3f9652cfe9ad029cdf1f5b0c0f5ae59170b930a45a8cc531a7b463d5fdb48"
    sha256 cellar: :any, x86_64_linux:      "2e651f8b76cf5b2124fbd46bb51ce412c8a0aa09a29de548be6f74c09cbeb5ca"
  end
  init
  desc "Interbase (Firebird) PHP extension"
  homepage "https://github.com/FirebirdSQL/php-firebird"
  url "https://github.com/FirebirdSQL/php-firebird/archive/refs/tags/v6.1.1.tar.gz"
  sha256 "e5c5ad44d997e8bfb8c983b487405c3f657f84f7c9cdf885ea050ffa9b59f777"
  revision 1
  license "PHP-3.01"

  livecheck do
    url "https://github.com/FirebirdSQL/php-firebird/tags"
    regex(/^v?(\d+(?:\.\d+)+)$/i)
  end

  depends_on "shivammathur/extensions/firebird-client"

  def install
    fb_prefix = Utils::Path.formula_opt_prefix("shivammathur/extensions/firebird-client")
    args = %W[
      --with-interbase=shared,#{fb_prefix}
    ]
    Dir.chdir buildpath do
      safe_phpize
      system "./configure", "--prefix=#{prefix}", phpconfig, *args
      system "make"
      prefix.install "modules/#{extension}.so"
      write_config_file
      add_include_files
    end
  end
end
