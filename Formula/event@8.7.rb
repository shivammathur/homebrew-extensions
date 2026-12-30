# typed: true
# frozen_string_literal: true

require File.expand_path("../Abstract/abstract-php-extension", __dir__)

# Class for Event Extension
class EventAT87 < AbstractPhpExtension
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
    manifest_sha256 "b7f6249e9b10c9a8d0163c816dae066186ff70da2459d197e5c888a7253eff22"
    sha256 cellar: :any, arm64_golden_gate: "fd8334158463d373ca0f81df757137cc663b9675d5d614e6b42ecbb9cdac4c48"
    sha256 cellar: :any, arm64_tahoe:       "95408abde486a648d1810878ca1dbb5bb65a21438f94c431a30f46bb8c6715ee"
    sha256 cellar: :any, arm64_sequoia:     "76acec625b444e40bda15439b4ffe33d2ae264a4c06223687f0a3e7a4fa16f10"
    sha256 cellar: :any, arm64_linux:       "e601712df178ba7b34cdebadff1cd09e4c842954ee7cea3cf299cab597acf000"
    sha256 cellar: :any, x86_64_linux:      "558656d96a38a7bc666fda02aa2da24225e8d2e28fa737d7ba344291c7e36957"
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
