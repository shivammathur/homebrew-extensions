# typed: true
# frozen_string_literal: true

require File.expand_path("../Abstract/abstract-php-extension", __dir__)

# Class for Event Extension
class EventAT56 < AbstractPhpExtension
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
    manifest_sha256 "5742e8e9177827fbb8e13baa2a7681b5519f6546e77c30e2cf5a7b1e1187f9c5"
    sha256 cellar: :any, arm64_golden_gate: "a8c1d16ace53da41459c3af176ab8fc47cc8db202ff4d7ec282ab3743e6e8b2d"
    sha256 cellar: :any, arm64_tahoe:       "75dc94003a61b15e0a4fa6a8a2fc1d7ab432d84091aebd8ae7e3d4279c8e8b7d"
    sha256 cellar: :any, arm64_sequoia:     "ee95be3713b01551d6f87f9988910c088acfb9c46a1931e267fae35baab1cbed"
    sha256 cellar: :any, arm64_linux:       "dcf25b883cd9f36d17810ab61aef8167620834e7a07dbfe07163d0fbecc7e91e"
    sha256 cellar: :any, x86_64_linux:      "1f612c1ae46609b1054c58641112a59403be797abb6c66519697278179bfe49f"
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
