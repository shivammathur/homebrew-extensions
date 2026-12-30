# typed: true
# frozen_string_literal: true

require File.expand_path("../Abstract/abstract-php-extension", __dir__)

# Class for Event Extension
class EventAT70 < AbstractPhpExtension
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
    manifest_sha256 "ab24fac98a4291be7cc3f0a5cb71fa2331f8d08f60bd9aa24413712b1ba65a1a"
    sha256 cellar: :any, arm64_golden_gate: "0510077a574d01753a06c57679e7121c745d55e2da44e1699b70e0e3615a06a7"
    sha256 cellar: :any, arm64_tahoe:       "1ee52e0f5b481262b1018b9eb0e0e5cd01fcd6b23030037019c32493d948b970"
    sha256 cellar: :any, arm64_sequoia:     "2c41a5046cab133f45bbd4d6981aedb076dddfb810a1d2e075550a2f8b630ecb"
    sha256 cellar: :any, arm64_linux:       "5fe3ed7cbce7c9f923a976f09934ffb05df41126e56fb922d1f673bc05350038"
    sha256 cellar: :any, x86_64_linux:      "d34ea3ba59861ccd97082e6e158c3d1e082fbfff501a1fee72dfd66f5f58d6ba"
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
