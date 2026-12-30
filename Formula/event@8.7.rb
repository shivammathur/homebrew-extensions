# typed: true
# frozen_string_literal: true

require File.expand_path("../Abstract/abstract-php-extension", __dir__)

# Class for Event Extension
class EventAT87 < AbstractPhpExtension
  init
  desc "Event PHP extension"
  homepage "https://github.com/rosmanov/pecl-event"
  url "https://pecl.php.net/get/event-4.0.2.tgz"
  sha256 "7677258f5dc324752b310cd7c3c5f64baf36b49a89708247bfe0a3d3218b0069"
  revision 1
  head "https://github.com/rosmanov/pecl-event.git", branch: "master"
  license "PHP-3.01"

  livecheck do
    url "https://pecl.php.net/rest/r/event/allreleases.xml"
    regex(/<v>(\d+\.\d+\.\d+(?:\.\d+)?)(?=<)/i)
  end

  bottle do
    root_url "https://ghcr.io/v2/shivammathur/extensions"
    manifest_sha256 "d5e2e9811a74e1182fe6dd4a953e47d91836092e3f2fdc3010e1d984031d1949"
    sha256 cellar: :any, arm64_golden_gate: "3ac9dadaf8f6e9d882e92dd90b209bcc76fc61f13ad5828a2718835334f51594"
    sha256 cellar: :any, arm64_tahoe:       "dc845ae781ba31b439d692927d60f9c468721935e1dc2abdcb26d447231f7bc2"
    sha256 cellar: :any, arm64_sequoia:     "ca7763061146a193690356bae0474d1dfcd5a6c1f2dcbdc235825a6db2da23ec"
    sha256 cellar: :any, arm64_linux:       "32e10285429aa1dafe74159f1ea736e6189bcd94d7f1fc4152f41bf2b6d3bc46"
    sha256 cellar: :any, x86_64_linux:      "75e53bdc9068c00d078b5d1d1a01df951af4629491c910ab202a0377f649d765"
  end

  depends_on "libevent"
  depends_on "openssl@4"

  def install
    args = %W[
      --with-event-core
      --with-event-extra
      --with-event-openssl
      --enable-event-sockets
      --with-openssl-dir=#{Utils::Path.formula_opt_prefix("openssl@4")}
      --with-event-libevent-dir=#{Utils::Path.formula_opt_prefix("libevent")}
    ]
    Dir.chdir "event-#{version}"
    safe_phpize
    system "./configure", "--prefix=#{prefix}", phpconfig, *args
    system "make"
    prefix.install "modules/#{extension}.so"
    write_config_file
    add_include_files
  end
end
