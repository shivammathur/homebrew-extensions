# typed: true
# frozen_string_literal: true

require File.expand_path("../Abstract/abstract-php-extension", __dir__)

# Class for Event Extension
class EventAT85 < AbstractPhpExtension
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
    manifest_sha256 "6df951602a2b6af2b5c42cf63b3218b79ee8e40b6eda04c9097757caeeea3f98"
    sha256 cellar: :any, arm64_golden_gate: "54623424f2b0f11c0c2cf0822059d9165e0120dd21a0f72cba60f96cda9c0104"
    sha256 cellar: :any, arm64_tahoe:       "aa916f6678d912d557406219e6e69b5c865386662b90927fe7c35595ce4ee67b"
    sha256 cellar: :any, arm64_sequoia:     "2625ca6343ac6b68c859a7d359d6fcac5fde06cd5757e14a064a746cb4e73281"
    sha256 cellar: :any, arm64_linux:       "6d87b907034c9b87608ef0ec53872aaec69ffc03573ec38eed6fc515d208c351"
    sha256 cellar: :any, x86_64_linux:      "ae7b7e37fdd8e9dd6715341be69ad8d0bc6c66bfba9f8f3aa0e956284d00f4fa"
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
