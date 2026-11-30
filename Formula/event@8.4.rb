# typed: true
# frozen_string_literal: true

require File.expand_path("../Abstract/abstract-php-extension", __dir__)

# Class for Event Extension
class EventAT84 < AbstractPhpExtension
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
    manifest_sha256 "230f4b5463aed359bb04e938538889b655571e88996a42dc30f2ab47f8ff905d"
    sha256 cellar: :any, arm64_golden_gate: "d0e4e3c0a457832b98f4115b009a7c0aa610112b1abe5188765c6cea895f6eb4"
    sha256 cellar: :any, arm64_tahoe:       "2e656bcf2cab4948d012b707cfff85c2836240cff7aa9fc039bbfe517e046105"
    sha256 cellar: :any, arm64_sequoia:     "559df00efcc3001c3ecdaf8e7d540e8ee4935ca73ee3262247557cc7b1469062"
    sha256 cellar: :any, arm64_linux:       "06ada7597c035203a8d5c5dae07eea02362170a8a6422c486e99d2348c726178"
    sha256 cellar: :any, x86_64_linux:      "21be6ea5422c3a7f454795ffca4a9bf195fb2489b225cf648a08e7897d4474d5"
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
