# typed: true
# frozen_string_literal: true

require File.expand_path("../Abstract/abstract-php-extension", __dir__)

# Class for Redis Extension
class PhpredisAT70 < AbstractPhpExtension
  init
  desc "Redis PHP extension"
  homepage "https://github.com/phpredis/phpredis"
  url "https://pecl.php.net/get/redis-5.3.7.tgz"
  sha256 "b958166ccda4f40bd17c6998f9e2239021ae644467cd8ad5c15def420aad65b0"
  head "https://github.com/phpredis/phpredis.git", branch: "develop"
  license "PHP-3.01"
  revision 2

  bottle do
    root_url "https://ghcr.io/v2/shivammathur/extensions"
    manifest_sha256 "16669059f5bf81d92e50cc5834159e0f2bfc5d18b4dfb895e8a83e376b6c9329"
    sha256 cellar: :any, arm64_golden_gate: "3e24c1bf2b7b7267cb8429a90286c06073c36be67853f190836e00fe89004275"
    sha256 cellar: :any, arm64_tahoe:       "2101424f9cb1992159b54de6185388dc4e721665d0a7a8f414747c62d8e0b01e"
    sha256 cellar: :any, arm64_sequoia:     "c6030e9ae1c5d4c377cdcbbfe900430815431b233a41facbf9fe6c7c277556a1"
    sha256 cellar: :any, arm64_linux:       "3809a5ddb351dcae7804acac0aa61653ae6f75c069cee6713e8dc33cf9584e15"
    sha256 cellar: :any, x86_64_linux:      "38b42449a67c63d17b923a8068328c1c2ff5b5a44485b7d9a1a2039d731e2203"
  end

  depends_on "liblzf"
  depends_on "lz4"
  depends_on "shivammathur/extensions/igbinary@7.0"
  depends_on "shivammathur/extensions/msgpack@7.0"
  depends_on "zstd"

  def patch_redis
    %w[igbinary msgpack].each do |e|
      mkdir_p "include/php/ext/#{e}"
      headers = Dir["#{Utils::Path.formula_opt_include("#{e}@7.0")}/**/*.h"]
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
