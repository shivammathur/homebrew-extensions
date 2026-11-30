# typed: true
# frozen_string_literal: true

require File.expand_path("../Abstract/abstract-php-extension", __dir__)

# Class for Event Extension
class EventAT81 < AbstractPhpExtension
  init
  desc "Event PHP extension"
  homepage "https://bitbucket.org/osmanov/pecl-event"
  url "https://pecl.php.net/get/event-4.0.0.tgz"
  sha256 "521b1c3bccc4eab78714b43740e20d91fb0b2591f90d8551cf8dafda09d71d2b"
  head "https://bitbucket.org/osmanov/pecl-event.git", branch: "master"
  license "PHP-3.01"

  livecheck do
    url "https://pecl.php.net/rest/r/event/allreleases.xml"
    regex(/<v>(\d+\.\d+\.\d+(?:\.\d+)?)(?=<)/i)
  end

  bottle do
    root_url "https://ghcr.io/v2/shivammathur/extensions"
    manifest_sha256 "e48e52e2f350da3a2292945d10a5cc606ce5fb06454289f63c22ff381bb3d65d"
    sha256 cellar: :any, arm64_golden_gate: "ee2eb45da61b7af5279648fad7bc60dc883b1f52045a45d52c449867a5a57a71"
    sha256 cellar: :any, arm64_tahoe:       "d0f096047276cf7920fdc9861b9d67a07622d5b468f7b2d9ee59b1ed9be98663"
    sha256 cellar: :any, arm64_sequoia:     "aab5a922c85ffed432e662c3c383f389e1679f48d3a7b343cc5ce79d2a2ea431"
    sha256 cellar: :any, arm64_linux:       "fb3e6416c1a42bf59ca9c9f688d7aa1923d7c35c6eea384661136f07162084f8"
    sha256 cellar: :any, x86_64_linux:      "fc349c04711c5834430ebd02eea5c6fc2cb978d67ae2c99495d4543443f8a473"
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
