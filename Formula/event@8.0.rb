# typed: true
# frozen_string_literal: true

require File.expand_path("../Abstract/abstract-php-extension", __dir__)

# Class for Event Extension
class EventAT80 < AbstractPhpExtension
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
    manifest_sha256 "82c8c4da7147cf2c2a8f5854021a41fe00705627cfed0eed8ad5837b581a5767"
    sha256 cellar: :any, arm64_golden_gate: "713fbc132de20697a6a5fe794d2ae5f834059a88352496313c0edadf84816816"
    sha256 cellar: :any, arm64_tahoe:       "6c9a5ebe1c4748997a95eac28ef7af0ae2c6a194b83c9c6620923f365943fbbd"
    sha256 cellar: :any, arm64_sequoia:     "ae20e77421089056a89267622c22fbc901a403ab88d84cfb67d542523ce46e91"
    sha256 cellar: :any, arm64_linux:       "b7cfc56621f3544926e33dacab5ad0f67146f4671e668b6531d2d2bb1e18fb60"
    sha256 cellar: :any, x86_64_linux:      "fda17e43f62f5ed8eee6d1bbc7f1e544fdd16492277e9d4e67eeea416bb38e2f"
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
