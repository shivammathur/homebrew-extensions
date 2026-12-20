# typed: true
# frozen_string_literal: true

require File.expand_path("../Abstract/abstract-php-extension", __dir__)

# Class for Apcu Extension
class ApcuAT71 < AbstractPhpExtension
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
    manifest_sha256 "418a85ae4b018323e4ec290f79fe8e8337ba4caa80a52673bc8274cfa1fb7fe5"
    sha256 cellar: :any_skip_relocation, arm64_golden_gate: "5d086b69a115c3f80e9929f883850b9fb585129cc1ef54fa5420424c2af56502"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:       "80921c9516fe886b7f0099bcb9db32eb07a186e4389dade8e72ed0e08f9f04b6"
    sha256 cellar: :any_skip_relocation, arm64_sequoia:     "f5fef9426ef1bef51ebc116f0729c983b034161b81a1037c8286c7767a4e1dae"
    sha256 cellar: :any,                 arm64_linux:       "1a18c6e870f497e5eba3e12ba1d5c4eceda42b10e428d971959f38edd9376df1"
    sha256 cellar: :any,                 x86_64_linux:      "47021fa2de625581f3d33ad6af44e72eda2fc7cdd84a58f62b6d0fbe074bedca"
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
