# typed: true
# frozen_string_literal: true

require File.expand_path("../Abstract/abstract-php-extension", __dir__)

# Class for Interbase Extension
class InterbaseAT87 < AbstractPhpExtension
  env :std

  bottle do
    root_url "https://ghcr.io/v2/shivammathur/extensions"
    sha256 cellar: :any, arm64_golden_gate: "0e90092ea9d7f809eea89679157070ea5224f1b6fd1f3117a5f3f22b11810117"
    sha256 cellar: :any, arm64_tahoe:       "7904c799ee0bfb85b9cb3a7a7914c4f7bf5847476176c400fd7efda685fb5d11"
    sha256 cellar: :any, arm64_sequoia:     "6ddbc2b6bd30ad254f4e4626549d53b19e066834c65fd004cf4f4cfc23820bf1"
    sha256 cellar: :any, arm64_linux:       "73e4479ce81d833e6589d623dd57e9d3c9731123bae63fcb437db3eddcced38b"
    sha256 cellar: :any, x86_64_linux:      "cccc13dfc9b3df0bce4b7f202a62ca29678e9063c30d69acf2a1dd9b8e36e757"
  end
  init
  desc "Interbase (Firebird) PHP extension"
  homepage "https://github.com/FirebirdSQL/php-firebird"
  url "https://github.com/FirebirdSQL/php-firebird/archive/refs/tags/v6.1.1.tar.gz"
  sha256 "e5c5ad44d997e8bfb8c983b487405c3f657f84f7c9cdf885ea050ffa9b59f777"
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
