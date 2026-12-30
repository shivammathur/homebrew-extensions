# typed: true
# frozen_string_literal: true

require File.expand_path("../Abstract/abstract-php-extension", __dir__)

# Class for Redis Extension
class PhpredisAT74 < AbstractPhpExtension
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
    manifest_sha256 "3dda3dd1907017bddce1610a092939625cbe9a6f1d9f03a0327b5a7e60e19cd2"
    sha256 cellar: :any, arm64_golden_gate: "93b801fe28bca9906900ef8bca800b9570c0b3e4a125da80745759b28ad1002b"
    sha256 cellar: :any, arm64_tahoe:       "9bd089e19fa48c8ff7d2d741406632a079d522d6aff9b0fb39883c5c4d136eca"
    sha256 cellar: :any, arm64_sequoia:     "74469d1af1f18db963ba24cf12a9eaae68ef0ec0a959ea8712d5225ae098d6a4"
    sha256 cellar: :any, arm64_linux:       "7ad1e7902b633360deea4ab7ae4be81eb8d0cb68f7ebab1639f227fcf201ce54"
    sha256 cellar: :any, x86_64_linux:      "c5ea60aeef738464aeac369648c4ec0052d2bbbe7589261b733ad22f049f668c"
  end

  depends_on "liblzf"
  depends_on "lz4"
  depends_on "shivammathur/extensions/igbinary@7.4"
  depends_on "shivammathur/extensions/msgpack@7.4"
  depends_on "zstd"

  def patch_redis
    %w[igbinary msgpack].each do |e|
      mkdir_p "include/php/ext/#{e}"
      headers = Dir["#{Utils::Path.formula_opt_include("#{e}@7.4")}/**/*.h"]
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
