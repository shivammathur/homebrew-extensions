# typed: true
# frozen_string_literal: true

require File.expand_path("../Abstract/abstract-php-extension", __dir__)

# Class for Phalcon5 Extension
class Phalcon5AT80 < AbstractPhpExtension
  init
  desc "Phalcon5 PHP extension"
  homepage "https://github.com/phalcon/cphalcon"
  url "https://pecl.php.net/get/phalcon-5.8.0.tgz"
  sha256 "d80b137763b790854c36555600a23b1aa054747efd0f29d8e1a0f0c5fa77f476"
  revision 1
  head "https://github.com/phalcon/cphalcon.git", branch: "master"
  license "BSD-3-Clause"

  bottle do
    root_url "https://ghcr.io/v2/shivammathur/extensions"
    manifest_sha256 "730406e68ab70453c8f9cf28ab838ece1a888e1bbd287b7b9a12b3d201f36d41"
    sha256 cellar: :any_skip_relocation, arm64_golden_gate: "acfcdf1e002b9658b2a80997ccaf2d122b71c6051f6e426d95005c9d361bf6fe"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:       "1169457ce640979de957e8dd0b599d5dc216a181e1db30ce6945e9d3c867200a"
    sha256 cellar: :any_skip_relocation, arm64_sequoia:     "3dfbe0f8cb9c9ff41e585c2a183571c8050a7b6cb467d7fda79863c27242965d"
    sha256 cellar: :any,                 arm64_linux:       "158d9ca776bf59b2870fe68b58980f005b54f1a6b59f7fbfd7d686471272155b"
    sha256 cellar: :any,                 x86_64_linux:      "7533227466029ef4b21d1627336fdc553d0acdb587cd7511b91a7d78f48b5e92"
  end

  depends_on "pcre"

  def install
    Dir.chdir "phalcon-#{version}"
    safe_phpize
    system "./configure", "--prefix=#{prefix}", phpconfig, "--enable-phalcon"
    system "make"
    prefix.install "modules/#{extension}.so"
    write_config_file
    add_include_files
  end
end
