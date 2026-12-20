# typed: true
# frozen_string_literal: true

require File.expand_path("../Abstract/abstract-php-extension", __dir__)

# Class for Apcu Extension
class ApcuAT73 < AbstractPhpExtension
  init
  desc "Apcu PHP extension"
  homepage "https://github.com/krakjoe/apcu"
  url "https://pecl.php.net/get/apcu-5.2.0.tgz"
  sha256 "3ee4330c8405c30f2befa8af0824d634cd8a08abf0393f999a56d2e44069281b"
  head "https://github.com/krakjoe/apcu.git", branch: "master"
  license "PHP-3.01"

  livecheck do
    url "https://pecl.php.net/rest/r/apcu/allreleases.xml"
    regex(/<v>(\d+\.\d+\.\d+(?:\.\d+)?)(?=<)/i)
  end

  bottle do
    root_url "https://ghcr.io/v2/shivammathur/extensions"
    manifest_sha256 "9f7b21e30763b7569f124774c692a0576258f7990c2456781a7119840382680c"
    sha256 cellar: :any_skip_relocation, arm64_golden_gate: "622c357256413efe71de4da9b949ae7f6fca64d6c0574981af6ea1eb67c4f101"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:       "0e9bbe4b6317c0efd4321b7f59a96b09c21124b1b21eccfe72a624826a0f338d"
    sha256 cellar: :any_skip_relocation, arm64_sequoia:     "2cbe26e8acd70f5d3142c087d3e4ba2ea8637a74895cf609a1e44412dc28adc8"
    sha256 cellar: :any,                 arm64_linux:       "3556efe5ed1eaad77870614b10cee494793159f997fee406301ffdf1abc6230c"
    sha256 cellar: :any,                 x86_64_linux:      "c4aa461cbe4a52138321fbc1924e51d3745a51fe7991a5aa7e4ffc328461ab55"
  end

  def install
    Dir.chdir "apcu-#{version}"
    safe_phpize
    system "./configure", "--prefix=#{prefix}", phpconfig, "--enable-apcu"
    system "make"
    prefix.install "modules/#{extension}.so"
    write_config_file
    add_include_files
  end
end
