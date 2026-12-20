# typed: true
# frozen_string_literal: true

require File.expand_path("../Abstract/abstract-php-extension", __dir__)

# Class for Apcu Extension
class ApcuAT83 < AbstractPhpExtension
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
    manifest_sha256 "8b67669af6736738cd3b4b057f72843c75eba36ab093bae5afecdf22abfbb6fd"
    sha256 cellar: :any_skip_relocation, arm64_golden_gate: "0118479ad65caee3eb3902567e0ac78023de7f22d035ada4c8f7495497d91aa0"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:       "39f76b82f3489f4ffedf90253ef0f0490aba3fd6617af13f75a9e7f57d3620b6"
    sha256 cellar: :any_skip_relocation, arm64_sequoia:     "4139e4ec09d912457f2a26bc83785fb12efa246f34047371e926df95d2e82fd0"
    sha256 cellar: :any,                 arm64_linux:       "dc208ed25c5f4b7ba92074878d3c4cb3e2bf37c33536aaa0b6fcd266a8bc6a74"
    sha256 cellar: :any,                 x86_64_linux:      "65cf6babb119da67f98b413f38a29d2125fc472e3dc204f885148ce1b80c655f"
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
