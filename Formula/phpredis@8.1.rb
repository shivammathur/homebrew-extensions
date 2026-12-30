# typed: true
# frozen_string_literal: true

require File.expand_path("../Abstract/abstract-php-extension", __dir__)

# Class for Redis Extension
class PhpredisAT81 < AbstractPhpExtension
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
    manifest_sha256 "7b4f1e02052dfa3e565070c777989c33e0754e813dba6c5c02d392bc74fb0a70"
    sha256 cellar: :any, arm64_golden_gate: "258c882cb169a7a174c72e98aefb1e314e4a1b6677e276b30f49a0a76464cce2"
    sha256 cellar: :any, arm64_tahoe:       "e527bf35c897588de77d7f8d727c167b32265311342e451d45359664a6b56343"
    sha256 cellar: :any, arm64_sequoia:     "15a4b40777accf52a7ba136e5e14ceaf3e34896531dc720f313b107c6fa50e7e"
    sha256 cellar: :any, arm64_linux:       "35756930f83fb5868072e0b20aa4a9788acfaa5f366bd15bb7e8a7af2683cfca"
    sha256 cellar: :any, x86_64_linux:      "e56ebba24b5b4e3e8dbaa4e7fe67a37fc38d203c0cb225a4ce9ce051a0d8f456"
  end

  depends_on "liblzf"
  depends_on "lz4"
  depends_on "shivammathur/extensions/igbinary@8.1"
  depends_on "shivammathur/extensions/msgpack@8.1"
  depends_on "zstd"

  def patch_redis
    %w[igbinary msgpack].each do |e|
      mkdir_p "include/php/ext/#{e}"
      headers = Dir["#{Utils::Path.formula_opt_include("#{e}@8.1")}/**/*.h"]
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
