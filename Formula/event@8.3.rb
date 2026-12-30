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
    manifest_sha256 "f53e301083518b6cf15b76ac60c8e3ff51b68089c05ba3c1b154066e3b4c16b2"
    sha256 cellar: :any, arm64_golden_gate: "262c002abf967596d715442796074a764b00164a59920f540d249a1e4cda1f1f"
    sha256 cellar: :any, arm64_tahoe:       "fa2b4a75dd24b3bb58ad81d8e086cd6c6f70001f516e401627b509478f8dcae6"
    sha256 cellar: :any, arm64_sequoia:     "609a4bc6dd3f9519dcabd54b25deb0df0953ad71ecf75630890482f7097c8225"
    sha256 cellar: :any, arm64_linux:       "bfd21b98d098ec3e4a85f76cccff2c11ed42517489aa274651f3d592ccfd6b87"
    sha256 cellar: :any, x86_64_linux:      "9886437ba5422cbea4dcce8f4698b86d8cb8e35216294b156324d1ec6cc509ea"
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
