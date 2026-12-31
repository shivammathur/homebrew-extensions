# typed: true
# frozen_string_literal: true

require File.expand_path("../Abstract/abstract-php-extension", __dir__)

# Class for Pdo Firebird Extension
class PdoFirebirdAT87 < AbstractPhpExtension
  init
  desc "PDO Firebird PHP extension"
  homepage "https://github.com/php/php-src"
  url "https://github.com/php/php-src/archive/8883eab4a30df1568aa0eea063afbfff57d57fed.tar.gz?commit=8883eab4a30df1568aa0eea063afbfff57d57fed"
  version "8.7.0"
  sha256 "a2555e17a694bba22359837fa8501b62ded94ba2f69ea3b0b24452162d2dfb00"
  revision 2
  head "https://github.com/php/php-src.git", branch: "master"
  license "PHP-3.01"

  bottle do
    root_url "https://ghcr.io/v2/shivammathur/extensions"
    rebuild 7
    manifest_sha256 "34d5f222327c6089299afd5aef57f7c1a40e51e6998eef73e672273ec1df75c1"
    sha256 cellar: :any, arm64_golden_gate: "1cae911e6663eb3320eb161ec5a1cf7209c2788a55b9647f0f5d621bd454a53c"
    sha256 cellar: :any, arm64_tahoe:       "31e6964c00a29b46bb008791f6a1b07906f3ebaac2420b37d903f3fda89ba659"
    sha256 cellar: :any, arm64_sequoia:     "9cd4bca873912eb7f1ea7629999a7ca8e92053707f26c68240a5f4652b0a2c9b"
    sha256 cellar: :any, arm64_linux:       "9eb18ee380f04cb49931cc7643080de5745874650e8e5742fc440648fe2a189e"
    sha256 cellar: :any, x86_64_linux:      "6edfb386272e907e3469d830aca7353358e6cb9ae4a1e316be60c3cae436c678"
  end

  depends_on "shivammathur/extensions/firebird-client"

  def install
    fb_prefix = Utils::Path.formula_opt_prefix("shivammathur/extensions/firebird-client")
    args = %W[
      --with-pdo-firebird=shared,#{fb_prefix}
    ]
    Dir.chdir buildpath/"ext/pdo_firebird" do
      safe_phpize
      ENV.append "CFLAGS", "-Wno-incompatible-function-pointer-types" if OS.mac?
      system "./configure", "--prefix=#{prefix}", phpconfig, *args
      system "make"
      prefix.install "modules/#{extension}.so"
      write_config_file
      add_include_files
    end
  end
end
