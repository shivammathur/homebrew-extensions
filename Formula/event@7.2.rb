# typed: true
# frozen_string_literal: true

require File.expand_path("../Abstract/abstract-php-extension", __dir__)

# Class for Event Extension
class EventAT72 < AbstractPhpExtension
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
    manifest_sha256 "3260640515b65d17c21533d950bd1e1660acf6f102713ebfca6d7f96dd612431"
    sha256 cellar: :any, arm64_golden_gate: "d8b1a098d60ea5d15178d3ea59a52bc25c8ce095f42ed1a442a1b8a64c277871"
    sha256 cellar: :any, arm64_tahoe:       "fd43ed8440d899edc1c548676b691b8af795655ab813cfaf4a9168ce7524abfe"
    sha256 cellar: :any, arm64_sequoia:     "edcb9760e3944201083d8dc87e44fe480ff176cb2f129dc094d10ac10fadf658"
    sha256 cellar: :any, arm64_linux:       "f6b2b9489ae408d6f3b6b9e165e15173d0f3394c9dbd9934400b14e471d37f67"
    sha256 cellar: :any, x86_64_linux:      "556e60e3552b8dca882612965519bd8c6a2623b280ea7acf06bc5ff423d87cc0"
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
