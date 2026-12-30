# typed: true
# frozen_string_literal: true

require File.expand_path("../Abstract/abstract-php-extension", __dir__)

# Class for Event Extension
class EventAT82 < AbstractPhpExtension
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
    manifest_sha256 "5bb786206630072ad728caa426b344d0fc79a569bccaafe31a73611d40cbc214"
    sha256 cellar: :any, arm64_golden_gate: "b086c5e2bd55e7da09da8ec8a30edfa7ee657d5fb9da91a1194f0a9703f3a19c"
    sha256 cellar: :any, arm64_tahoe:       "f7b4814db57d4190d33673d1530f8acc92711187537dfed441ad68b0635b10da"
    sha256 cellar: :any, arm64_sequoia:     "91ba58240f0379952796a86718d10a69c4abd0515b969a1891a359ae1481dc86"
    sha256 cellar: :any, arm64_linux:       "213e5da8c629b36317889be683caa49381c8fbd36e34acf2bb16f44d5a43eb49"
    sha256 cellar: :any, x86_64_linux:      "af3ea541903b23879e01a3df1fb937b2ed9b1c9ef9027b986baa1fd00f99e16f"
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
