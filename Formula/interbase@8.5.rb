# typed: true
# frozen_string_literal: true

require File.expand_path("../Abstract/abstract-php-extension", __dir__)

# Class for Interbase Extension
class InterbaseAT85 < AbstractPhpExtension
  env :std

  bottle do
    root_url "https://ghcr.io/v2/shivammathur/extensions"
    manifest_sha256 "2bd8ef458856d1c315972befec5f9c40d00e2d8b44784e338bc3df7c74f7d503"
    sha256 cellar: :any, arm64_golden_gate: "4c56ea073918f5db3d9c81354746c3499039d965380295360d70e9bf9f85761d"
    sha256 cellar: :any, arm64_tahoe:       "b69f8fea92f6311cb4c30eec57926e71e6443afece71ac2ef8b0eaf960a40660"
    sha256 cellar: :any, arm64_sequoia:     "d11f5e70b9ec4d3c8882e9554470519b8d80e25ccd04dd622f57e066051029b0"
    sha256 cellar: :any, arm64_linux:       "b168fc259f22c1876bd503b74ec3ac9522b17a3489f32f296bd25ae51b28fd71"
    sha256 cellar: :any, x86_64_linux:      "33a8943452a6a9c408253eb9a3ef34406921bc9239f6dc354a56d85bd93df9b4"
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
