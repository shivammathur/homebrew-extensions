# typed: true
# frozen_string_literal: true

require File.expand_path("../Abstract/abstract-php-extension", __dir__)

# Class for Event Extension
class EventAT83 < AbstractPhpExtension
  init
  desc "Event PHP extension"
  homepage "https://bitbucket.org/osmanov/pecl-event"
  url "https://pecl.php.net/get/event-4.0.2.tgz"
  sha256 "7677258f5dc324752b310cd7c3c5f64baf36b49a89708247bfe0a3d3218b0069"
  head "https://bitbucket.org/osmanov/pecl-event.git", branch: "master"
  license "PHP-3.01"

  livecheck do
    url "https://pecl.php.net/rest/r/event/allreleases.xml"
    regex(/<v>(\d+\.\d+\.\d+(?:\.\d+)?)(?=<)/i)
  end

  bottle do
    root_url "https://ghcr.io/v2/shivammathur/extensions"
    manifest_sha256 "9a1aa301191553f0b475c3edfc09601f71782a6119cf9349d4d89e1af1d938e8"
    sha256 cellar: :any, arm64_golden_gate: "41d0608cbaa445bca2f962143fbbc3ce82b955e0ceba8b5da98ad195959e60d6"
    sha256 cellar: :any, arm64_tahoe:       "b085198610c0ad328b5fa5f8e9f2fa2871adc6a357b72b30f2a08b20d8fdf3a6"
    sha256 cellar: :any, arm64_sequoia:     "bf5042e334c30714d06defde09fd4d273d11bb791dd48687a79a5db8780161fa"
    sha256 cellar: :any, arm64_linux:       "8948cb5f5b880fea28dc45dc0240cc1dba06df7b71fee8a9d4ea82b013c25962"
    sha256 cellar: :any, x86_64_linux:      "a1474c7dfc941548eb1085a63613999a18748611e5c676d06831a78dc02006d6"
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
