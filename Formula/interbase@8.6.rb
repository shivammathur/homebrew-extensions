# typed: true
# frozen_string_literal: true

require File.expand_path("../Abstract/abstract-php-extension", __dir__)

# Class for Interbase Extension
class InterbaseAT86 < AbstractPhpExtension
  env :std

  bottle do
    root_url "https://ghcr.io/v2/shivammathur/extensions"
    manifest_sha256 "669e5e24f8e308273f053ce727dad48668d7f6a9e638ad47fc1f8e05aeedd6b5"
    sha256 cellar: :any, arm64_golden_gate: "d50d6f1f49c5d4b12055c55d5422ce42adbf8ac5da263727f8cac5c9e14892ba"
    sha256 cellar: :any, arm64_tahoe:       "60c5b74c1fcc7d41f27dc2a4a898b0a9f8bd891aa8682e7aca4dfeb75f222c7a"
    sha256 cellar: :any, arm64_sequoia:     "55764af2abdcd7c777e9f80cd7be89e7fc8b41463cfaf750fb503b892cbcb508"
    sha256 cellar: :any, arm64_linux:       "ecd474fdb19a2f526cf82363cc7f0f5e9f710d127a0b9a6c40e61a3d0164628c"
    sha256 cellar: :any, x86_64_linux:      "09448b9d4e7d76e62464e3fa927572e694eca78acb97716b126cc38040014ab1"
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
