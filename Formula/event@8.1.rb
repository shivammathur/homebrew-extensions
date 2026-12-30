# typed: true
# frozen_string_literal: true

require File.expand_path("../Abstract/abstract-php-extension", __dir__)

# Class for Event Extension
class EventAT81 < AbstractPhpExtension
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
    manifest_sha256 "6c9c2425194f285e2b299570905fcd1e30533c4848257bbe16f37ae64765133d"
    sha256 cellar: :any, arm64_golden_gate: "d7c7f187494ef01f0c75403d6317ae4e97f54d31914b387eb584cb13a8c36e34"
    sha256 cellar: :any, arm64_tahoe:       "79173095700676dc1585395f633ee27f01b1eccccaf227a7530c17ac781f7f65"
    sha256 cellar: :any, arm64_sequoia:     "5418cee191bd27b4cdeee8561343dd4fcc7119a8eb3e5192dcee66728610a8bf"
    sha256 cellar: :any, arm64_linux:       "0746550471147414b448d137dd69f38f9ad7b064a061243166f9ed22853ff080"
    sha256 cellar: :any, x86_64_linux:      "0b105cd63d2fdd51402b4901c84c0c1914b923c35dd5adfd8199f053ef1af2fd"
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
