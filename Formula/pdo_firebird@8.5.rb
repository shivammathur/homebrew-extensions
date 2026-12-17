# typed: true
# frozen_string_literal: true

require File.expand_path("../Abstract/abstract-php-extension", __dir__)

# Class for Pdo Firebird Extension
class PdoFirebirdAT85 < AbstractPhpExtension
  init
  desc "PDO Firebird PHP extension"
  homepage "https://github.com/php/php-src"
  url "https://www.php.net/distributions/php-8.5.14.tar.xz"
  sha256 "1aa2b57cb65747377cb76c54c21780b6fb5b1906af431f8e2812e5ab3435e17e"
  head "https://github.com/php/php-src.git", branch: "PHP-8.5"
  license "PHP-3.01"

  livecheck do
    url "https://www.php.net/downloads?source=Y"
    regex(/href=.*?php[._-]v?(8\.5(?:\.\d+)*)\.t/i)
  end

  bottle do
    root_url "https://ghcr.io/v2/shivammathur/extensions"
    manifest_sha256 "aa039b7cd08d52ac5003bb892cb54bd0253c4fa37ccce2b673c61bedcbc79fdd"
    sha256 cellar: :any, arm64_golden_gate: "e549e8b040fc8562331c1e8c179a4266fbda1f636394b5105e4d9020120cda4a"
    sha256 cellar: :any, arm64_tahoe:       "5578cb673af2dbf5d72e89dd6ebc41d983b4ac7eda07bcb274eaede1ceaa2bb0"
    sha256 cellar: :any, arm64_sequoia:     "5bd7914027ced6d0eeb64286bc83954cc0abc9b160a10dc34f8b9816714f125f"
    sha256 cellar: :any, arm64_linux:       "859ce9fae4201bc2ed4aabc37ef043cd2a928a898f3ec9ca7142c8412afd5374"
    sha256 cellar: :any, x86_64_linux:      "9a3c1cdc4fe17ce5408a43adf4bc98433d306cdc4e33b090eb0b7a374b433876"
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
