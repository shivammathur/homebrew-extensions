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
    manifest_sha256 "5596764765ebff86961108bb10ad402c89f2e42d39e46786444f86604ce3081f"
    sha256 cellar: :any, arm64_golden_gate: "b4d7c80b063a2948142305af85f6cb8b36fbc012ac43ce98d9c736c8eb0d5144"
    sha256 cellar: :any, arm64_tahoe:       "a3e0d5d0dfdc7669bc3dd0a09080201f23f7e99c47060fbfc7f7fb6da847f089"
    sha256 cellar: :any, arm64_sequoia:     "2b28c58d96cc98380db6a742584ef7511b5d2fe1487928369c2bfa8da8005373"
    sha256 cellar: :any, arm64_linux:       "0e84571a6c57712be570543747bd7cdde00b8224e41d296ee7eb3b7ac2ffc0d6"
    sha256 cellar: :any, x86_64_linux:      "d441a986b6978f7d5339d805e12fa7eaf6b68d9e3a934bbc33157ac7e63afe28"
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
