# typed: true
# frozen_string_literal: true

require File.expand_path("../Abstract/abstract-php-extension", __dir__)

# Class for Event Extension
class EventAT85 < AbstractPhpExtension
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
    manifest_sha256 "9be89bf11f9e433ff2e051a3ea244243c4b34d99ad6697d8919f9c5b4c76ea06"
    sha256 cellar: :any, arm64_golden_gate: "90b38d22526e5a9812353fe9f445cbd498b8cc3b94bb7699f1594c43fa4af89e"
    sha256 cellar: :any, arm64_tahoe:       "ad5a163ea96533afdee5bbb1ba934ca70aa990f27d15bc54857e29e99c39af1a"
    sha256 cellar: :any, arm64_sequoia:     "5e842a02816333611c4bd897ecf11228cf87853435bd36ea84bbf474aadab6c5"
    sha256 cellar: :any, arm64_linux:       "3d2fe8a9693aaf0c3a436df5195f2ac45382bb2d9d3ec41dedc65a16bffd1a87"
    sha256 cellar: :any, x86_64_linux:      "e77d9ec2bd4381dfe31f5872b5b1666950ad7cde9b4d44a54f94a6220b73ebc8"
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
