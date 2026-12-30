# typed: true
# frozen_string_literal: true

require File.expand_path("../Abstract/abstract-php-extension", __dir__)

# Class for Redis Extension
class PhpredisAT73 < AbstractPhpExtension
  init
  desc "Redis PHP extension"
  homepage "https://github.com/phpredis/phpredis"
  url "https://pecl.php.net/get/redis-6.1.0.tgz"
  sha256 "f10405f639fe415e9ed4ec99538e72c90694d8dbd62868edcfcd6a453466b48c"
  revision 1
  head "https://github.com/phpredis/phpredis.git", branch: "develop"
  license "PHP-3.01"

  bottle do
    root_url "https://ghcr.io/v2/shivammathur/extensions"
    manifest_sha256 "e116871c5a97b0adf6856e04b839007fb751ec69f339de63a052b2c08199f9cb"
    sha256 cellar: :any, arm64_golden_gate: "2240b777a1647490eeed3aa6d5cede5891db6de4bb244e99af1bb1c174d2db66"
    sha256 cellar: :any, arm64_tahoe:       "616bb7b1d1f87718e2db60f9e0c23d579d7269896446f825b7dd911388d5897f"
    sha256 cellar: :any, arm64_sequoia:     "4db60ea50163cda8e02fb94048e8c49280a6c02e00559afc16b2651be3426d4e"
    sha256 cellar: :any, arm64_linux:       "2d3fb588429119ae193977f6cf30ad366909c7cb65f23e18950e02ccce70702d"
    sha256 cellar: :any, x86_64_linux:      "07add890f1aea9e6018b4058d19adb5fc059ce189a088f86f6325984e6cce702"
  end

  depends_on "liblzf"
  depends_on "lz4"
  depends_on "shivammathur/extensions/igbinary@7.3"
  depends_on "shivammathur/extensions/msgpack@7.3"
  depends_on "zstd"

  def patch_redis
    %w[igbinary msgpack].each do |e|
      mkdir_p "include/php/ext/#{e}"
      headers = Dir["#{Utils::Path.formula_opt_include("#{e}@7.3")}/**/*.h"]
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
