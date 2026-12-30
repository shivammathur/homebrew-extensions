# typed: true
# frozen_string_literal: true

require File.expand_path("../Abstract/abstract-php-extension", __dir__)

# Class for Phalcon5 Extension
class Phalcon5AT82 < AbstractPhpExtension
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
    manifest_sha256 "68a60a93764a561baee1af7d83e7ea0bdcb9db2523b6dd1ec14a48840d00286a"
    sha256 cellar: :any_skip_relocation, arm64_golden_gate: "d651d81cfdbab9aeb93c5c61a543b0da634d2002de28917264b8c58c70b288b3"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:       "0d2f674a257406eda79913c15784f3b85852c4687aa6f0b554d8dffc5d6e61ef"
    sha256 cellar: :any_skip_relocation, arm64_sequoia:     "c54345b8f700d81574b3fd8b45682b2daec95d8f492af5ac03a59b400abc93dd"
    sha256 cellar: :any,                 arm64_linux:       "1cc79a21cc51eedd77cf498bca27cf9edce5bf2ba796840436fb50567113da5c"
    sha256 cellar: :any,                 x86_64_linux:      "d128748226872fb2a6ec5136a371bd51bdbf42696b051830a75cfc6a132699aa"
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
