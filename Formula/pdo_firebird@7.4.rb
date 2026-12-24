# typed: true
# frozen_string_literal: true

require File.expand_path("../Abstract/abstract-php-extension", __dir__)

# Class for Pdo Firebird Extension
class PdoFirebirdAT74 < AbstractPhpExtension
  init
  desc "PDO Firebird PHP extension"
  homepage "https://github.com/php/php-src"
  url "https://github.com/shivammathur/php-src-backports/archive/16c792ffdee6416b21b9ceea71feb3ea56867647.tar.gz"
  version "7.4.33"
  sha256 "54e333936c57504efa9ebd3eb68c6f6e7b2c45a75488368ceb771bdb6dcbdbd8"
  license "PHP-3.01"

  bottle do
    root_url "https://ghcr.io/v2/shivammathur/extensions"
    rebuild 8
    manifest_sha256 "e0553964e52074cf17aeee5e2c288a4d808315f7ab099aa4cb6b08bcbbdc64fd"
    sha256 cellar: :any, arm64_golden_gate: "9a5037404b7541f3c0c190d1593a0fccd6a5df8cc2a15f02b97fde05ece9367c"
    sha256 cellar: :any, arm64_tahoe:       "f2efb39e6d6a2d151750da7cee30602b1c6b5b168c88bc93d6cd3ac4d21c6326"
    sha256 cellar: :any, arm64_sequoia:     "534669a32f8e6a830fab81e867eab6c8345a58159e94093535147ded9eac9ec7"
    sha256 cellar: :any, arm64_linux:       "8974969270c6cc64f8a2338d25f77b2151e3ec1f5690e990d6f63e4b4e11e57b"
    sha256 cellar: :any, x86_64_linux:      "ce3b905d257019c7e7bdb7f3bbbe7f98d2b2d0f8923cb7f33f4514c841b3e163"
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
