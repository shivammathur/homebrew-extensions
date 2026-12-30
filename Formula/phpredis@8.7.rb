# typed: true
# frozen_string_literal: true

require File.expand_path("../Abstract/abstract-php-extension", __dir__)

# Class for Redis Extension
class PhpredisAT87 < AbstractPhpExtension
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
    manifest_sha256 "780173cefac8ea267afba33aa43d4d63f0f1083b461c4039775e28cf17cd07a7"
    sha256 cellar: :any, arm64_golden_gate: "311f83659fd336160b3a83f5c84a02cfadc1a5b71cd5847599504cb48dc8c1ad"
    sha256 cellar: :any, arm64_tahoe:       "9fc73024cfa9619637dcec4565e41484a956c3fd690bf1b4ee39698b47f0fad7"
    sha256 cellar: :any, arm64_sequoia:     "4c329fc4d450766b6f13bf2c7c3e1c5b4e70ae031117ed2c4feb9f3534483ac5"
    sha256 cellar: :any, arm64_linux:       "2963c874fee9c736e48c2e635d2450b9a7e3c240e204077e9cba80c99dab5bec"
    sha256 cellar: :any, x86_64_linux:      "41849d0c5d5dbb79a66fbe96188c1abc7fc22cfdf4717c8aacaed676b7f20ac3"
  end

  depends_on "liblzf"
  depends_on "lz4"
  depends_on "shivammathur/extensions/igbinary@8.7"
  depends_on "shivammathur/extensions/msgpack@8.7"
  depends_on "zstd"

  def patch_redis
    %w[igbinary msgpack].each do |e|
      mkdir_p "include/php/ext/#{e}"
      headers = Dir["#{Utils::Path.formula_opt_include("#{e}@8.7")}/**/*.h"]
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
