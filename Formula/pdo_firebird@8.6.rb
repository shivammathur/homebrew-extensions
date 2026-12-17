# typed: true
# frozen_string_literal: true

require File.expand_path("../Abstract/abstract-php-extension", __dir__)

# Class for Pdo Firebird Extension
class PdoFirebirdAT86 < AbstractPhpExtension
  init
  desc "PDO Firebird PHP extension"
  homepage "https://github.com/php/php-src"
  url "https://www.php.net/distributions/php-8.6.1.tar.xz"
  sha256 "0f10e14e6ba8727db99623ec63f71db63f7057bb64553b6da5b6332673cb95dd"
  head "https://github.com/php/php-src.git", branch: "PHP-8.6"
  license "PHP-3.01"

  livecheck do
    url "https://www.php.net/downloads?source=Y"
    regex(/href=.*?php[._-]v?(8\.6(?:\.\d+)*)\.t/i)
  end

  bottle do
    root_url "https://ghcr.io/v2/shivammathur/extensions"
    manifest_sha256 "7bfc717d0b321adab8add5044ea300813962c44e0d67f85ceb815bea4cd1d49d"
    sha256 cellar: :any, arm64_golden_gate: "81f01a1727f40a3488308e8ef098c3f6ab2d7a497669391c4fcf49446e0961e7"
    sha256 cellar: :any, arm64_tahoe:       "b63218a123f65bbe3ee5bb6732689729b1448bda2a763360aa4bba09034a08c4"
    sha256 cellar: :any, arm64_sequoia:     "a213691f63a885056849b738f46a9cffbfccaecd3910f8e50464258fcb0aa9f8"
    sha256 cellar: :any, arm64_linux:       "6ab4c04f86c0b0f170540e209c9838757c286ef2b8455e93a48ab25eb888a1c4"
    sha256 cellar: :any, x86_64_linux:      "7873ea3c9eac7edf7c3944283f46299466bcb472b6c5465bb3f4fb3b70acca88"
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
