# typed: true
# frozen_string_literal: true

require File.expand_path("../Abstract/abstract-php-extension", __dir__)

# Class for Event Extension
class EventAT73 < AbstractPhpExtension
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
    manifest_sha256 "ae0648c3775f264e7062b4e81e485a8201af1e264febd591bfebe01d0766140b"
    sha256 cellar: :any, arm64_golden_gate: "6cf774032282cc3303d6be244638ae343202c083bc2c9d2907c9966e2d10d3b4"
    sha256 cellar: :any, arm64_tahoe:       "5a915b0ea89a6857d61d2595d9280d17f33ec460f7cb8e59f35f009af7a3a06c"
    sha256 cellar: :any, arm64_sequoia:     "e0a144b9558b8fa82959226083507391af9505dd48540f63f7ff651e1e05ba3c"
    sha256 cellar: :any, arm64_linux:       "3ce20e4e96f2f7bc9ceb6e7b8ef3186d58c22ad7025cb385642ee127b11c87b0"
    sha256 cellar: :any, x86_64_linux:      "0fae2d0e78d480684d77b27df3b05bea296807cddbc3f773afad6e324b4d07cf"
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
