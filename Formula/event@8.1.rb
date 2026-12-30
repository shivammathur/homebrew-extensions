# typed: true
# frozen_string_literal: true

require File.expand_path("../Abstract/abstract-php-extension", __dir__)

# Class for Event Extension
class EventAT81 < AbstractPhpExtension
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
    manifest_sha256 "3d81eccd0edea5f4501df958321b71150fd7249c0633579d784f6b6264a72ce5"
    sha256 cellar: :any, arm64_golden_gate: "7522f35ee909f10d4bbbbd2b7bd66212faf1b71b5e8f5170d28c2ee6eee9ed08"
    sha256 cellar: :any, arm64_tahoe:       "e0a581347c6328ebd14c97500ed91b5ba34d2d738c49221e1ad0335696d68465"
    sha256 cellar: :any, arm64_sequoia:     "11a8848f656d8704b549d13b4c5ddc39ff62b48b364d527d883e7c04136423b9"
    sha256 cellar: :any, arm64_linux:       "486a4ab57bfa13b636b41207bf15441e530fdde243cb2506ce871388e9a746ae"
    sha256 cellar: :any, x86_64_linux:      "924fab0a34d70c209148a1e51367313f3d60fb15ac975090a1e66c0be28d87d0"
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
