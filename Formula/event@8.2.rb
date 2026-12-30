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
    manifest_sha256 "a29e03a1af12f9d2c5c50201bcd658c1c12d241c33d63066251596e767e65173"
    sha256 cellar: :any, arm64_golden_gate: "5e45f2ba06b519532e5d5299ef6f4dc9763724f057e50f312b3ec4d243fb1a7f"
    sha256 cellar: :any, arm64_tahoe:       "41d0418f9f26e88fb31e08805be4e4d300946ed52cbf78b75d5d4e5108c249db"
    sha256 cellar: :any, arm64_sequoia:     "c7cf302bde8695332c6385cde4149d23a5cb400d098330e3c0a8863e90673fe4"
    sha256 cellar: :any, arm64_linux:       "46552819ae807514565304fc032aa9d62478774b0a92b66f535fcc8cb06ef47d"
    sha256 cellar: :any, x86_64_linux:      "f1384ab98fb1f120ede45da44969347a03c43dd2766ea912824cba1dce0752bd"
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
