# typed: true
# frozen_string_literal: true

require File.expand_path("../Abstract/abstract-php-extension", __dir__)

# Class for Event Extension
class EventAT71 < AbstractPhpExtension
  init
  desc "Event PHP extension"
  homepage "https://github.com/rosmanov/pecl-event"
  url "https://pecl.php.net/get/event-3.2.0.tgz"
  sha256 "fb3d4e3c9fdc79125274f2b46461492923edec6b489ed7077973f7e65f41dc1c"
  revision 1
  head "https://github.com/rosmanov/pecl-event.git", branch: "master"
  license "PHP-3.01"

  livecheck do
    url "https://pecl.php.net/rest/r/event/allreleases.xml"
    regex(/<v>(\d+\.\d+\.\d+(?:\.\d+)?)(?=<)/i)
  end

  bottle do
    root_url "https://ghcr.io/v2/shivammathur/extensions"
    manifest_sha256 "ca2bc78fb0b352dcf975397db92f6869ecbb6ff51dc8490265bc0ad7b2575bc8"
    sha256 cellar: :any, arm64_golden_gate: "41187d7b57e8702ae429a12946c2a499b42c1e5398b2af307813b41f07be1a2a"
    sha256 cellar: :any, arm64_tahoe:       "25d25809eef184f50d3c781b4e842a5da347e8110714d64c4af57248a3dc2fcf"
    sha256 cellar: :any, arm64_sequoia:     "9d96f7815f92004b80515c83b1444870a8fb1a9ea1ffda8918a7201e669934b7"
    sha256 cellar: :any, arm64_linux:       "829cf3df587ca6c2bf97ca3c7898dce528f75fe4fc52760c14942d9946de3f47"
    sha256 cellar: :any, x86_64_linux:      "4f03a60c997ffedb3a7a205b9317ac019201eec3ce925d19a733cd401b12029c"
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
