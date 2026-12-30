# typed: true
# frozen_string_literal: true

require File.expand_path("../Abstract/abstract-php-extension", __dir__)

# Class for Redis Extension
class PhpredisAT56 < AbstractPhpExtension
  init
  desc "Redis PHP extension"
  homepage "https://github.com/phpredis/phpredis"
  url "https://pecl.php.net/get/redis-4.3.0.tgz"
  sha256 "c0f04cec349960a842b60920fb8a433656e2e494eaed6e663397d67102a51ba2"
  revision 1
  head "https://github.com/phpredis/phpredis.git", branch: "develop"
  license "PHP-3.01"

  bottle do
    root_url "https://ghcr.io/v2/shivammathur/extensions"
    manifest_sha256 "435a45b1bee36e8b11d4fb138cbc36786fe800688f5abce6fa44c9be30053734"
    sha256 cellar: :any, arm64_golden_gate: "56ae58f1f65659a75314d21c7d18dc4362947528a103f9c0852f4b0901794fd0"
    sha256 cellar: :any, arm64_tahoe:       "f3f2a3e99e809bf45b0133e26be1c4874a24ace6440041002b70e41bd2f08341"
    sha256 cellar: :any, arm64_sequoia:     "6347940ae625d91d9a5b8015c81a127bf76ed16836ad4a99785c430a393aa81d"
    sha256 cellar: :any, arm64_linux:       "3d76ecb7d6437070d87862ebd6d3895c4145c84494220b31910c86a0b98196c3"
    sha256 cellar: :any, x86_64_linux:      "165a052dbfae1a8ec9a89043011b960c1ee786dae464029bc4fdfe8c99400705"
  end

  depends_on "liblzf"
  depends_on "shivammathur/extensions/igbinary@5.6"

  def patch_redis
    mkdir_p "include/php/ext/igbinary"
    headers = Dir["#{Utils::Path.formula_opt_include("igbinary@5.6")}/**/*.h"]
    (buildpath/"redis-#{version}/include/php/ext/igbinary").install_symlink headers unless headers.empty?
  end

  def install
    args = %w[
      --enable-redis
      --enable-redis-igbinary
      --enable-redis-lzf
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
