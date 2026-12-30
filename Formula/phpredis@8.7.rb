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
    manifest_sha256 "ff9a5c643e50984970bda964aff819cfeacd5389655973686249829f55272192"
    sha256 cellar: :any, arm64_golden_gate: "e50c621c19a0962ab51cafb59d176dc58a07a93da9ab435f629cc86ca560f8fb"
    sha256 cellar: :any, arm64_tahoe:       "31eaf898093a5d064495d356a95967e1bd7ea156e7ecd59810c6a234607d3240"
    sha256 cellar: :any, arm64_sequoia:     "94504fd35c39277e55f4afb671e757a3eb9aa24d0183a956274c568d5a606b74"
    sha256 cellar: :any, arm64_linux:       "707f8c481cd72e483f42218c4e3ea05aa4875d0021b3b3190cbcd235f48eec31"
    sha256 cellar: :any, x86_64_linux:      "54617489fd389416576ef8f95e1f921b5af2899bd6fcdc6cfec3254f2a986fc4"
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
