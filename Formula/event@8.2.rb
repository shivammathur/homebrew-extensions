# typed: true
# frozen_string_literal: true

require File.expand_path("../Abstract/abstract-php-extension", __dir__)

# Class for Event Extension
class EventAT82 < AbstractPhpExtension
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
    manifest_sha256 "bbb7713824861e29793b3b19b119ed08346fdbb5cf0b45bb1bef2525511de081"
    sha256 cellar: :any, arm64_golden_gate: "27dbee8ac528047c1317d6d2172bb812c456e806e9838ca4a7ef63605dc39328"
    sha256 cellar: :any, arm64_tahoe:       "1573febe37d7d1ca696b51242e97a50a0a6cd6086b1cc7b3e5b280c907bcd7bc"
    sha256 cellar: :any, arm64_sequoia:     "d35789c34a8e880db466a3e9e4db2a60c62a67ac151b490aa553af335ddba886"
    sha256 cellar: :any, arm64_linux:       "86a153288f8e03cbbbaa1d6c28ca0a7d27e0c464570cf49ef7c628fbeab76d50"
    sha256 cellar: :any, x86_64_linux:      "090f0c9e023919a65635b6c6a92ab80e6cd9029c8f600815e935f7bf3fa58b95"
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
