# typed: true
# frozen_string_literal: true

require File.expand_path("../Abstract/abstract-php-extension", __dir__)

# Class for Phalcon5 Extension
class Phalcon5AT83 < AbstractPhpExtension
  init
  desc "Phalcon5 PHP extension"
  homepage "https://github.com/phalcon/cphalcon"
  url "https://pecl.php.net/get/phalcon-5.25.0.tgz"
  sha256 "b0e84dcd41b7d9647bbce7af1a5467aab8d73d02da4b4ef6c703320dac0b213b"
  revision 1
  head "https://github.com/phalcon/cphalcon.git", branch: "master"
  license "BSD-3-Clause"

  livecheck do
    url "https://pecl.php.net/rest/r/phalcon/allreleases.xml"
    regex(/<v>(\d+\.\d+\.\d+(?:\.\d+)?)(?=<)/i)
  end

  bottle do
    root_url "https://ghcr.io/v2/shivammathur/extensions"
    manifest_sha256 "85a371dbd4d146f0eb7bad5901c99003cc8caeb1bdde103b4fbed45c9d02bf06"
    sha256 cellar: :any_skip_relocation, arm64_golden_gate: "a3fe6951ef2b5789f6a66bf693f0960b0fb93b7bd6e15fc33022d30b7162d50a"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:       "a5d7c94b1f5367c5f4b044a7a0fc3278bc9f910d137217916d0ec42350ec35e2"
    sha256 cellar: :any_skip_relocation, arm64_sequoia:     "130c347623248915fa21bd5da26c404c954fde03ff9dfcd566f5658e6471ad47"
    sha256 cellar: :any,                 arm64_linux:       "1c26a2a88f058bae9711df9fe87b7a1de62ff1ba03d740abdb7fa6895695e20a"
    sha256 cellar: :any,                 x86_64_linux:      "fc5a309faa3869f6f6ab3cb0d1c33a7f07c662364483d854f10181ee560a1a8f"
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
