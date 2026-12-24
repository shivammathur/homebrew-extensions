# typed: true
# frozen_string_literal: true

require File.expand_path("../Abstract/abstract-php-extension", __dir__)

# Class for Pdo Firebird Extension
class PdoFirebirdAT73 < AbstractPhpExtension
  init
  desc "PDO Firebird PHP extension"
  homepage "https://github.com/php/php-src"
  url "https://github.com/shivammathur/php-src-backports/archive/bf7eb9c3f8027ef781e4e67f5459bc885d735690.tar.gz"
  version "7.3.33"
  sha256 "cfca3fa7269178b51191c861c25a022b57d81e885f408904ffe34e0d4b5d6841"
  license "PHP-3.01"

  bottle do
    root_url "https://ghcr.io/v2/shivammathur/extensions"
    rebuild 7
    manifest_sha256 "531dbb964b410a5231ff8b08ff1cdafa55d9c0b4be5df47b5388b0036577415c"
    sha256 cellar: :any, arm64_golden_gate: "1284b70a8a50d0259381c77d5601009a3e0cfa3b532d8b23c5a957ee436ba6c6"
    sha256 cellar: :any, arm64_tahoe:       "aa74a94f25025c4b094c7dfac484d6b7537f8269e2cc084cb40fc43a783c832c"
    sha256 cellar: :any, arm64_sequoia:     "be1d243f8229bc53d7a118afa8357dbbf3dca90f00e96a746d8f6c5bd857de69"
    sha256 cellar: :any, arm64_linux:       "d529a1e08697ca07b49384b1216b5d753ee16caaffec11170db8c1df405cd180"
    sha256 cellar: :any, x86_64_linux:      "78e72ef2feb28532a5614df83db8461ca0d6e8f293e39d6e4c6c7a05c44476a1"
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
