# typed: true
# frozen_string_literal: true

require File.expand_path("../Abstract/abstract-php-extension", __dir__)

# Class for Event Extension
class EventAT86 < AbstractPhpExtension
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
    manifest_sha256 "5642dc36c2c3aef7f7460a684679908a571f83470509eb3d9f5f9f86cc247869"
    sha256 cellar: :any, arm64_golden_gate: "ad66c4eb4ee174e02451a9a1d69ec656046fbe5f4a33b93ff94a1bb7cb1ffe8a"
    sha256 cellar: :any, arm64_tahoe:       "23fd3b981e9ee648e0b2cf17e8d9f34aabbc0a6783a4feefb3797531d75f095f"
    sha256 cellar: :any, arm64_sequoia:     "080c0df3ae8192f1ccbcf0e8b1bee8cc6cb62d5347bacd1020a3029fc61b7502"
    sha256 cellar: :any, arm64_linux:       "6049920a56d9bca511246d3c3a1e97a904b9205e14f9a63be3d0852b67487739"
    sha256 cellar: :any, x86_64_linux:      "75c0e308730145da5638e4f754d9e3ed3eccf63ced6c7226a86ae01a9c3b4a2d"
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
