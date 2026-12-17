# typed: true
# frozen_string_literal: true

require File.expand_path("../Abstract/abstract-php-extension", __dir__)

# Class for Pdo Firebird Extension
class PdoFirebirdAT83 < AbstractPhpExtension
  init
  desc "PDO Firebird PHP extension"
  homepage "https://github.com/php/php-src"
  url "https://www.php.net/distributions/php-8.3.38.tar.xz"
  sha256 "c66ae4a604629c44af9a702a60961053cbc989c3b1796c5d8f525a5a8f0ea415"
  head "https://github.com/php/php-src.git", branch: "PHP-8.3"
  license "PHP-3.01"

  livecheck do
    url "https://www.php.net/downloads?source=Y"
    regex(/href=.*?php[._-]v?(8\.3(?:\.\d+)*)\.t/i)
  end

  bottle do
    root_url "https://ghcr.io/v2/shivammathur/extensions"
    manifest_sha256 "2c743df8c216dfd4c78ce6e2902f5d0ca29a221ffff93250db048ef6d4b414dd"
    sha256 cellar: :any, arm64_golden_gate: "777001d8d4ad88951519ac74318de987cde56da353686b311a68ffc358379448"
    sha256 cellar: :any, arm64_tahoe:       "07bb444611c7e3e9c9c9a3c4a6464e9a52c530804611ef0e8a22f990eae8d996"
    sha256 cellar: :any, arm64_sequoia:     "d0b8cb6bd518338d3dd7326beee3b92cc3c82f7e1a3d865e52986ab67272da1e"
    sha256 cellar: :any, arm64_linux:       "6f5d4307f2f5b04cf22264e1de0add857ea46ba1a7e1ebe55905612ffed718eb"
    sha256 cellar: :any, x86_64_linux:      "35b09cb764d5161fee96c56b6c2e762ebb64da5b12b2b8869516dc3ffaa78ca7"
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
