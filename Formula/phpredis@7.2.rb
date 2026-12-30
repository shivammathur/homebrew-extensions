# typed: true
# frozen_string_literal: true

require File.expand_path("../Abstract/abstract-php-extension", __dir__)

# Class for Redis Extension
class PhpredisAT72 < AbstractPhpExtension
  init
  desc "Redis PHP extension"
  homepage "https://github.com/phpredis/phpredis"
  url "https://pecl.php.net/get/redis-6.0.2.tgz"
  sha256 "01aeccb0e14f897fe56f0509be6e6991ff0ad459f9d34e95e4556d02699b9a03"
  revision 1
  head "https://github.com/phpredis/phpredis.git", branch: "develop"
  license "PHP-3.01"

  bottle do
    root_url "https://ghcr.io/v2/shivammathur/extensions"
    manifest_sha256 "9df8a251ac03ac9967c32bb518bcd811b9ea5eed161929a3af8ed51d03c2b226"
    sha256 cellar: :any, arm64_golden_gate: "8370bc577f203a067b5e7822a70972a178ab1c8d98e292f0153029877b4ba538"
    sha256 cellar: :any, arm64_tahoe:       "391b3a461a1732bf0e022bb664875757b9fd3830d41cec1e2f8b1169c7a93685"
    sha256 cellar: :any, arm64_sequoia:     "06dcb448555cbb9f894d46fe7c61b892657a6100a49c166a2e949de6d686952f"
    sha256 cellar: :any, arm64_linux:       "c1e0e39c94e51f629a1fb96496a9c0f40252f50ce12f2f00f222e2b10571cdac"
    sha256 cellar: :any, x86_64_linux:      "165834bf50f3591f5bb107c67fa1d97c45f6ab5e3f81b2be2d16ffd71c613e6e"
  end

  depends_on "liblzf"
  depends_on "lz4"
  depends_on "shivammathur/extensions/igbinary@7.2"
  depends_on "shivammathur/extensions/msgpack@7.2"
  depends_on "zstd"

  def patch_redis
    %w[igbinary msgpack].each do |e|
      mkdir_p "include/php/ext/#{e}"
      headers = Dir["#{Utils::Path.formula_opt_include("#{e}@7.2")}/**/*.h"]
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
