# typed: true
# frozen_string_literal: true

require File.expand_path("../Abstract/abstract-php-extension", __dir__)

# Class for Event Extension
class EventAT87 < AbstractPhpExtension
  init
  desc "Event PHP extension"
  homepage "https://bitbucket.org/osmanov/pecl-event"
  url "https://pecl.php.net/get/event-4.0.0.tgz"
  sha256 "521b1c3bccc4eab78714b43740e20d91fb0b2591f90d8551cf8dafda09d71d2b"
  head "https://bitbucket.org/osmanov/pecl-event.git", branch: "master"
  license "PHP-3.01"

  livecheck do
    url "https://pecl.php.net/rest/r/event/allreleases.xml"
    regex(/<v>(\d+\.\d+\.\d+(?:\.\d+)?)(?=<)/i)
  end

  bottle do
    root_url "https://ghcr.io/v2/shivammathur/extensions"
    manifest_sha256 "800ecd39f3cc7103dc211fd872bfa8ffb1167f58690f3d7772a1138e2898b13f"
    sha256 cellar: :any, arm64_golden_gate: "70d9b5d228cd36eb07c9c4dfbb3de47fd27e256d97942e67787c8c37571cfebd"
    sha256 cellar: :any, arm64_tahoe:       "d2178af4f50b8b0d0ef6db74ff942897c1ba135f9cc04db3e37ac574432a530f"
    sha256 cellar: :any, arm64_sequoia:     "851a5f3c0d691dd9baa98b48c81ebb7eb3d84eb3e660efc90d50714b92f7795a"
    sha256 cellar: :any, arm64_linux:       "b3b638d5186d5fbdc773e995a3397336e2f741229f4d1b18e734de7ee2b48aaa"
    sha256 cellar: :any, x86_64_linux:      "4ddc49154d0279e7097fb4d6d2b012aa2b5ca444a1903b6c6b17f6f746cd9940"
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
