# typed: true
# frozen_string_literal: true

require File.expand_path("../Abstract/abstract-php-extension", __dir__)

# Class for Pdo Firebird Extension
class PdoFirebirdAT82 < AbstractPhpExtension
  init
  desc "PDO Firebird PHP extension"
  homepage "https://github.com/php/php-src"
  url "https://www.php.net/distributions/php-8.2.37.tar.xz"
  sha256 "aa378de49f461ec66f17e9f6ed6df755452744680fad67275df60e70b40c4263"
  head "https://github.com/php/php-src.git", branch: "PHP-8.2"
  license "PHP-3.01"

  livecheck do
    url "https://www.php.net/downloads?source=Y"
    regex(/href=.*?php[._-]v?(8\.2(?:\.\d+)*)\.t/i)
  end

  bottle do
    root_url "https://ghcr.io/v2/shivammathur/extensions"
    manifest_sha256 "1638caee5ea85376c9960c08b3cb4abbb859418b386c55bcc4ea185f48531877"
    sha256 cellar: :any, arm64_golden_gate: "413fb22b98eff71fcbfc0c5a180878513c34f0c1deb4f7192dfdd49f51a43a7a"
    sha256 cellar: :any, arm64_tahoe:       "786301327ca4b62e37b2707b9edf4cead3475d4e0474e0a56458af8cadd3b08b"
    sha256 cellar: :any, arm64_sequoia:     "c803551188a317c76d4f5a10f7e3a2673f75c40dde245a786188a98ab1ead671"
    sha256 cellar: :any, arm64_linux:       "b02b2ce2adbd56a2402495abf3aa0ae958bbadaef40c50510efa4d23f12af898"
    sha256 cellar: :any, x86_64_linux:      "5e4f7e83e036b8e059c97ea974bd1282b6e79f562d246e59923dc75011a2ea23"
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
