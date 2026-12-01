# typed: true
# frozen_string_literal: true

require File.expand_path("../Abstract/abstract-php-extension", __dir__)

# Class for Interbase Extension
class InterbaseAT84 < AbstractPhpExtension
  env :std

  bottle do
    root_url "https://ghcr.io/v2/shivammathur/extensions"
    manifest_sha256 "22709f022536d82e4cb7992959d77c47a6af064f43f51be6510d210289f46e0d"
    sha256 cellar: :any, arm64_golden_gate: "1c28facf89831bf0e338a0e075890458aece8bb5f6df9770d23e5ee4d2255727"
    sha256 cellar: :any, arm64_tahoe:       "5ddc3f3c1362f28cfaaa905a94e5436e145b0a9669c58de656d73e437b5d3f25"
    sha256 cellar: :any, arm64_sequoia:     "e32a087c0a86a14698eeffda997b59d4af9ce5f889dd02f0fc5301c7a8d94f38"
    sha256 cellar: :any, arm64_linux:       "1e86fc6209e98dc85c89c52b6ec3c797b0664d9d524b04c7c64567fd8a622516"
    sha256 cellar: :any, x86_64_linux:      "628199857a5205e3da21d0083e708e80654d6cf6dfcad7a1ef5e94e7195a9873"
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
