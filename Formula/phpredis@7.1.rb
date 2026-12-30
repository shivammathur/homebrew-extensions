# typed: true
# frozen_string_literal: true

require File.expand_path("../Abstract/abstract-php-extension", __dir__)

# Class for Redis Extension
class PhpredisAT71 < AbstractPhpExtension
  init
  desc "Redis PHP extension"
  homepage "https://github.com/phpredis/phpredis"
  url "https://pecl.php.net/get/redis-5.3.7.tgz"
  sha256 "b958166ccda4f40bd17c6998f9e2239021ae644467cd8ad5c15def420aad65b0"
  revision 1
  head "https://github.com/phpredis/phpredis.git", branch: "develop"
  license "PHP-3.01"

  bottle do
    root_url "https://ghcr.io/v2/shivammathur/extensions"
    manifest_sha256 "6d481dc7b778a8b34d780fcb3fef653ee715f27c118265be9d4a7c40718093d8"
    sha256 cellar: :any, arm64_golden_gate: "4c29e6cbbae06c5842951aa8526f8d88f5396dba6c3610b119a83ea8684cfc25"
    sha256 cellar: :any, arm64_tahoe:       "d4a37cfde57b15009e845a7370361d3a84c5495cf2a7cbf8233a9fdb5edb22a8"
    sha256 cellar: :any, arm64_sequoia:     "2ba33ae3c2890a4b307554b0234ce8b80b5bb641d5ba9335466bc109904ac95c"
    sha256 cellar: :any, arm64_linux:       "cb287e46b202742ed5461457545b311cf2a3c3802da85dd01dd81360cf16925f"
    sha256 cellar: :any, x86_64_linux:      "e2bd63702c0e8acc6455bcd99841927106ed8927b762dc851965d9c95dc72214"
  end

  depends_on "liblzf"
  depends_on "lz4"
  depends_on "shivammathur/extensions/igbinary@7.1"
  depends_on "shivammathur/extensions/msgpack@7.1"
  depends_on "zstd"

  def patch_redis
    %w[igbinary msgpack].each do |e|
      mkdir_p "include/php/ext/#{e}"
      headers = Dir["#{Utils::Path.formula_opt_include("#{e}@7.1")}/**/*.h"]
      (buildpath/"redis-#{version}/include/php/ext/#{e}").install_symlink headers unless headers.empty?
    end
  end

  def install
    args = %W[
      --enable-redis
      --enable-redis-igbinary
      --enable-redis-lz4
      --enable-redis-lzf
      --enable-redis-msgpack
      --enable-redis-zstd
      --with-liblz4=#{Utils::Path.formula_opt_prefix("lz4")}
      --with-libzstd=#{Utils::Path.formula_opt_prefix("zstd")}
    ]

    on_macos do
      args << "--with-liblzf=#{Utils::Path.formula_opt_prefix("liblzf")}"
    end

    Dir.chdir "redis-#{version}"
    patch_redis
    safe_phpize
    system "./configure", "--prefix=#{prefix}", phpconfig, *args
    system "make"
    prefix.install "modules/#{extension}.so"
    write_config_file
    add_include_files
  end
end
