# typed: true
# frozen_string_literal: true

require File.expand_path("../Abstract/abstract-php-extension", __dir__)

# Class for Redis Extension
class PhpredisAT83 < AbstractPhpExtension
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
    manifest_sha256 "b4da486728baa69079337d764456878478ff87b6afe52d60bcbafd1fc482c414"
    sha256 cellar: :any, arm64_golden_gate: "3ec328f7c80e891e0346ccd583b27bf87dcc00479b269f94516932d60e615d25"
    sha256 cellar: :any, arm64_tahoe:       "66941d3ff530a1820be259b5831b4658a1aeeb867859e40f0c4c9e88a2553fba"
    sha256 cellar: :any, arm64_sequoia:     "865b3d806ed3a6f86e2e567e829aa1317ec276e496ae638692c737d58d563464"
    sha256 cellar: :any, arm64_linux:       "cb9e44d695decd16e08084cfa184935a5d39995f5ca59ee06ea33af4724e5be9"
    sha256 cellar: :any, x86_64_linux:      "e432346901c50507093d209fe4c2f8f502abecb513023a8a83baf3678c7e70c7"
  end

  depends_on "liblzf"
  depends_on "lz4"
  depends_on "shivammathur/extensions/igbinary@8.3"
  depends_on "shivammathur/extensions/msgpack@8.3"
  depends_on "zstd"

  def patch_redis
    %w[igbinary msgpack].each do |e|
      mkdir_p "include/php/ext/#{e}"
      headers = Dir["#{Utils::Path.formula_opt_include("#{e}@8.3")}/**/*.h"]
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
