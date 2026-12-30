# typed: true
# frozen_string_literal: true

require File.expand_path("../Abstract/abstract-php-extension", __dir__)

# Class for Event Extension
class EventAT74 < AbstractPhpExtension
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
    manifest_sha256 "2ba439bd6c9ef842d5b0e9fd0e83317692d50bbc6c4128fc6ce2952f24137473"
    sha256 cellar: :any, arm64_golden_gate: "61e1592e946df1c8b8af760129355cb0e0d63c5a6a3a99c360062e817dc05e79"
    sha256 cellar: :any, arm64_tahoe:       "ce276423c74de5c59366bc1e98e5f3848008a4f57c23685f0581885392dcffa0"
    sha256 cellar: :any, arm64_sequoia:     "cbe3b0cd63ea6965a7c0fb3c7a14f96a3f579aafb207ef016372f2525f87770b"
    sha256 cellar: :any, arm64_linux:       "d36a389a5504f6b0959c384e2c328b07cdb0da4889b30d0eba0fbf4a7e0e12c2"
    sha256 cellar: :any, x86_64_linux:      "a837f3d0e99f9e6667bc66d9340f33265f6a6e0c9a583a5854f06f61bbfbff59"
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
