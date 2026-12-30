# typed: true
# frozen_string_literal: true

require File.expand_path("../Abstract/abstract-php-extension", __dir__)

# Class for Redis Extension
class PhpredisAT85 < AbstractPhpExtension
  init
  desc "Redis PHP extension"
  homepage "https://github.com/phpredis/phpredis"
  url "https://pecl.php.net/get/redis-6.4.0.tgz"
  sha256 "d57629a0f312a0b5e6ff7c8b68c57774c743904682ee0e7ac13a2f050cd1a97a"
  revision 1
  head "https://github.com/phpredis/phpredis.git", branch: "develop"
  license "PHP-3.01"

  livecheck do
    url "https://pecl.php.net/rest/r/redis/allreleases.xml"
    regex(/<v>(\d+\.\d+\.\d+(?:\.\d+)?)(?=<)/i)
  end

  bottle do
    root_url "https://ghcr.io/v2/shivammathur/extensions"
    manifest_sha256 "6502db50e423d4fa0a3e068469b9fcc6097cd31265fd57b19d9e9bb9029e356a"
    sha256 cellar: :any, arm64_golden_gate: "d16d0e81fd8f36a1f06cd409f72cdf69c9c47e530af18862bde0ebf2e7b886c1"
    sha256 cellar: :any, arm64_tahoe:       "d1a2fc4c23ac58cb9336d56311918c30aaa119dfa8a9390cf0c82203366937bc"
    sha256 cellar: :any, arm64_sequoia:     "8318f6cf50ca323ead48f5002d716b752ec2d6626f6e28626a54bf34520a1ccc"
    sha256 cellar: :any, arm64_linux:       "c43dcc27346614f3172ebd2d91f79d804952bc173f2fbb6875ed4d337aa2d55e"
    sha256 cellar: :any, x86_64_linux:      "1aefbc05e8907816e164222f0f81d2c5cdf5b71d49ed6a11e4fae8f4ec3f9c59"
  end

  depends_on "liblzf"
  depends_on "lz4"
  depends_on "shivammathur/extensions/igbinary@8.5"
  depends_on "shivammathur/extensions/msgpack@8.5"
  depends_on "zstd"

  def patch_redis
    %w[igbinary msgpack].each do |e|
      mkdir_p "include/php/ext/#{e}"
      headers = Dir["#{Utils::Path.formula_opt_include("#{e}@8.5")}/**/*.h"]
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
    patch_spl_symbols
    safe_phpize
    system "./configure", "--prefix=#{prefix}", phpconfig, *args
    system "make"
    prefix.install "modules/#{extension}.so"
    write_config_file
    add_include_files
  end
end
