# typed: true
# frozen_string_literal: true

require File.expand_path("../Abstract/abstract-php-extension", __dir__)

# Class for Gnupg Extension
class GnupgAT87 < AbstractPhpExtension
  init
  desc "Gnupg PHP extension"
  homepage "https://github.com/php-gnupg/php-gnupg"
  url "https://pecl.php.net/get/gnupg-1.5.4.tgz"
  sha256 "4d4a0980759bf259e4129ef02cb592bbeb103b4005e7b4bb6945d79488951a50"
  revision 3
  head "https://github.com/php-gnupg/php-gnupg.git", branch: "master"
  license "BSD-2-Clause"

  livecheck do
    url "https://pecl.php.net/rest/r/gnupg/allreleases.xml"
    regex(/<v>(\d+\.\d+\.\d+(?:\.\d+)?)(?=<)/i)
  end

  bottle do
    root_url "https://ghcr.io/v2/shivammathur/extensions"
    manifest_sha256 "074d178ee4c5423bcc6147eaa691b8c2dcb2bcbbede923f2615e183b588e6598"
    sha256 cellar: :any, arm64_golden_gate: "596a94cc2fe20aa7cc48a16fad6433d73652d2cb3310fdada3d6b2897efe82dd"
    sha256 cellar: :any, arm64_tahoe:       "135eb0e67127c63fe766bcf94d1259bd5dfbea679ed1a331db9eba8a5585254a"
    sha256 cellar: :any, arm64_sequoia:     "b39e5aab4787a581e7d7dbf9c89dfe9bb892743479627ff72a56e70959357605"
    sha256 cellar: :any, arm64_linux:       "b233e925f88d888e3f703205053d7a2831df753e1423fdc3fbafb50ba2802da8"
    sha256 cellar: :any, x86_64_linux:      "f93434530645f2014f0be1791c542544bdd15349dda2d3f21d57450b7d21dff9"
  end

  depends_on "gpgme"

  def install
    args = %W[
      --with-gnupg=#{Utils::Path.formula_opt_prefix("gpgme")}
    ]
    Dir.chdir "gnupg-#{version}"
    inreplace "phpc/phpc.h", "XtOffsetOf", "offsetof"
    safe_phpize
    system "./configure", "--prefix=#{prefix}", phpconfig, *args
    system "make"
    prefix.install "modules/#{extension}.so"
    write_config_file
    add_include_files
  end
end
