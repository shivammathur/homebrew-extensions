# typed: true
# frozen_string_literal: true

require File.expand_path("../Abstract/abstract-php-extension", __dir__)

# Class for Event Extension
class EventAT86 < AbstractPhpExtension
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
    manifest_sha256 "6e91a1ff077ed9599e08a0a725e10ebcecb0dd74835736503ca7c13d6262eef7"
    sha256 cellar: :any, arm64_golden_gate: "6713b3e0881bb67858911d90dde0f562834e2f6670802b09270d75d06770ef6c"
    sha256 cellar: :any, arm64_tahoe:       "9ddd225bd37a619b5670a983f5bbea02872cadc4e129a00ab8a0f290acde5e80"
    sha256 cellar: :any, arm64_sequoia:     "c3812eaa13a1cb1a4409d80111e54863dfde22de315e2c413f15316c7dee4818"
    sha256 cellar: :any, arm64_linux:       "e5e5bb0c81f1dbc37282e60f592e5b6bcf15c09bfa9d8b000eed70509b224566"
    sha256 cellar: :any, x86_64_linux:      "9e13f1369df7616d17ac0227b92dc7aa6071d0a411cca0064a4095f383017af6"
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
