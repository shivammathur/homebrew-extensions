# typed: true
# frozen_string_literal: true

require File.expand_path("../Abstract/abstract-php-extension", __dir__)

# Class for Event Extension
class EventAT84 < AbstractPhpExtension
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
    manifest_sha256 "c28df95331a7fafee7ba5694191c6307aee9a792070d3c355cd2590bb4fe6b67"
    sha256 cellar: :any, arm64_golden_gate: "d677df64ea3f6c332c76792fa4482c466a77ffa10659b9f92345a984f9da1cdc"
    sha256 cellar: :any, arm64_tahoe:       "c8570addf02935872cf94ec5e3f99f7cf277648fc322767306b9b64e14aa8485"
    sha256 cellar: :any, arm64_sequoia:     "f4740f81091526e315346e201b29172cb5b700ca5efb09f7fd032df66b673d5c"
    sha256 cellar: :any, arm64_linux:       "0edb8b9acef6c1a7daea8f9c986d62c747417ba8ee14bbc5df3972bb5ae0ea08"
    sha256 cellar: :any, x86_64_linux:      "279d419e9eb50260c8302be6eee09eaa9b9d5ac31f1ad7064002c2d361d74491"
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
