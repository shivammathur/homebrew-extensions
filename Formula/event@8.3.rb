# typed: true
# frozen_string_literal: true

require File.expand_path("../Abstract/abstract-php-extension", __dir__)

# Class for Event Extension
class EventAT83 < AbstractPhpExtension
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
    manifest_sha256 "d609f516a6bee93c918d07797cd918c9a52682c481c96435f25719883c6f3c16"
    sha256 cellar: :any, arm64_golden_gate: "c79d383f1e39cc50147db34d5ca4db448a6edf57917c073c16d7cbecff865c81"
    sha256 cellar: :any, arm64_tahoe:       "3b8f99aa172d575cff8d2f41238c0cda801384386e3480e07106c8a8e016776f"
    sha256 cellar: :any, arm64_sequoia:     "8e580d09f5b87bbae55f4dbdef41d639ecad1687fd8db93e9d2fe7b017804cec"
    sha256 cellar: :any, arm64_linux:       "6935457e30a91aef7b3b9f1523bb966f3d6a807d7c07ad962e5407ccbe60d25a"
    sha256 cellar: :any, x86_64_linux:      "46016f193b5a5e411cfe7c04bd5952c0e0daa0e92407558a31a18b7df7d6b820"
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
