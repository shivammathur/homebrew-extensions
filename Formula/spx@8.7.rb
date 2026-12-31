# typed: true
# frozen_string_literal: true

require File.expand_path("../Abstract/abstract-php-extension", __dir__)

class SpxAT87 < AbstractPhpExtension
  init
  desc "SPX is a simple & straight-forward PHP profiler"
  homepage "https://github.com/NoiseByNorthwest/php-spx"
  url "https://github.com/NoiseByNorthwest/php-spx/archive/refs/tags/v0.4.22.tar.gz"
  sha256 "6f89addd100d3d71168c094612eb8e1c06fd8062da6ee4d9df5b31bdfc4de160"
  revision 3
  head "https://github.com/NoiseByNorthwest/php-spx.git", branch: "master"
  license "GPL-3.0-or-later"

  livecheck do
    url :stable
    strategy :github_latest
  end

  bottle do
    root_url "https://ghcr.io/v2/shivammathur/extensions"
    manifest_sha256 "3ea3bc6cf00b92bb85c5b481497fde8e63f42eec4fed4e9a707604e8f203df99"
    sha256 arm64_golden_gate: "cd0c161d40e52bb83049defac014c736600652cb4f0d0ea4c62897dc5d7cdaf9"
    sha256 arm64_tahoe:       "a8ab83f5adea0e6fcb2be53cf8d4a631edb45c4a9a3c7cc4ea071d7607cfea68"
    sha256 arm64_sequoia:     "3eec26c5b36bf5b7ace1a39a646e834d730179971ed863fa09824c405d34e41f"
    sha256 arm64_linux:       "1e4235aa5c99b39b1c625c28142bfa04479a8d4011f4fa299c83dafc39092d7c"
    sha256 x86_64_linux:      "ccc10ed0d55f28bbbc967f19feec5d5446803913e5ce8816d64cc0ded044a198"
  end

  depends_on "zlib"

  def install
    args = %W[
      --enable-spx
      --with-zlib-dir=#{Utils::Path.formula_opt_prefix("zlib")}
      --with-spx-assets-dir=#{pkgshare}
    ]
    inreplace "src/php_spx.h", /ZEND_MODULE_API_NO.*/, "0"
    inreplace "config.m4", "-std=gnu90", "-std=gnu11"
    safe_phpize
    system "./configure", "--prefix=#{prefix}", phpconfig, *args
    system "make"
    system "make", "install-spx-ui-assets"
    prefix.install "modules/#{extension}.so"
    write_config_file
  end
end
