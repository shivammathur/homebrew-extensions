# typed: true
# frozen_string_literal: true

require File.expand_path("../Abstract/abstract-php-extension", __dir__)

# Class for Interbase Extension
class InterbaseAT87 < AbstractPhpExtension
  env :std

  bottle do
    root_url "https://ghcr.io/v2/shivammathur/extensions"
    manifest_sha256 "1274141b9883f7b6a09b756d376a5f25ff15616d67997942c1a57b8401c77662"
    sha256 cellar: :any, arm64_golden_gate: "60dc5e449fbd556b5acc1d64bb2362c437f8d5f20f76661fd999df8f9c742bbf"
    sha256 cellar: :any, arm64_tahoe:       "dd36ac8bc06328268d1cc0ca8680a4356239718bb4262ca80f02098feb575858"
    sha256 cellar: :any, arm64_sequoia:     "1cd33d2c69f1ee6758f9a5fcd40b6428a98f1b21674f4615ff1223b89fa022eb"
    sha256 cellar: :any, arm64_linux:       "85c155e404c9c0346ae53062754ee2ecd71052affddf32a3dc82addbb781813a"
    sha256 cellar: :any, x86_64_linux:      "10a439945f89cfc466139011c84fc00e724b40f9520b503d5f05ca1afd813416"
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
