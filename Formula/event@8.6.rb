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
    manifest_sha256 "ca5767a5877975dda3abcffc6b361815957f28355141b00e1748188fe418bbc1"
    sha256 cellar: :any, arm64_golden_gate: "01b769954ed6c96cd92074c8be73bd834d135cbb5f67fb2f8754780a416765c7"
    sha256 cellar: :any, arm64_tahoe:       "0cff97fb2b9a886b59b8fc783b90f4502d10c9d3d7a643067b857d9798bcc80f"
    sha256 cellar: :any, arm64_sequoia:     "2d65790c40993013a7f966a6900c7f8e2c07bc7f71275ebeb98b67b6bc55881a"
    sha256 cellar: :any, arm64_linux:       "a0b3187fd6a02ad2f27b60722515d47a1211db953443989bb1b903037b2ed6db"
    sha256 cellar: :any, x86_64_linux:      "602123712c823d5f2fd58442318b866001207ac58ac75ed0e8982b575727a634"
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
