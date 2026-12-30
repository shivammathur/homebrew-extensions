# typed: true
# frozen_string_literal: true

require File.expand_path("../Abstract/abstract-php-extension", __dir__)

# Class for Event Extension
class EventAT85 < AbstractPhpExtension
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
    manifest_sha256 "e773b8f37765f45bdb7ab58de4fd189d6aca0c6fc123685077ed46b4fe94a10a"
    sha256 cellar: :any, arm64_golden_gate: "c16c5c68dd96fe168b3229a5e278aef04a8efbffa0a39a7154bbefb81260a713"
    sha256 cellar: :any, arm64_tahoe:       "da9d6b08802d60a0d356caf0aae172bd5294e5fc231832d28cbb375ace4b6f38"
    sha256 cellar: :any, arm64_sequoia:     "2583dc285f7d05fa22526f3599f299ee35975c0f33ece43d9ad6369a440a4d7a"
    sha256 cellar: :any, arm64_linux:       "b7fd1585fee48a399129583104927001c5a242adeb6e1d14b55e51ad98d500ac"
    sha256 cellar: :any, x86_64_linux:      "54f123158d4aab91f754953a1b688c404609d769660567d165d0ae0ce979c17a"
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
