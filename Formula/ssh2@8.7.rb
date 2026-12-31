# typed: true
# frozen_string_literal: true

require File.expand_path("../Abstract/abstract-php-extension", __dir__)

# Class for Ssh2 Extension
class Ssh2AT87 < AbstractPhpExtension
  init
  desc "Ssh2 PHP extension"
  homepage "https://github.com/php/pecl-networking-ssh2"
  url "https://pecl.php.net/get/ssh2-1.6.1.tgz"
  sha256 "2212d8266df54654b282ca681ee9b82f312a776e801b667b288d80f3541741ed"
  revision 1
  head "https://github.com/php/pecl-networking-ssh2.git", branch: "master"
  license "PHP-3.01"

  livecheck do
    url "https://pecl.php.net/rest/r/ssh2/allreleases.xml"
    regex(/<v>(\d+\.\d+\.\d+(?:\.\d+)?)(?=<)/i)
  end

  bottle do
    root_url "https://ghcr.io/v2/shivammathur/extensions"
    manifest_sha256 "82249334b8085b1165fd64ba803c4dc1c1cf4bace1efcc48907bd1194f63d903"
    sha256 cellar: :any, arm64_golden_gate: "f18d8f3f75780898c4fdbcdda2aefbca2e339e4e2cc82c85fb2dfa7f3ef15d77"
    sha256 cellar: :any, arm64_tahoe:       "2e827fdbd49d682645aea9da7248665860581fc94d9038955c52768c754d6354"
    sha256 cellar: :any, arm64_sequoia:     "c61954635492660948398e0533ab2df0c8b64a4809cc702f62b027f594bef94a"
    sha256 cellar: :any, arm64_linux:       "84b715ec1d7368671919ff4ed12b2c59da04c3ce6fa9fe8e4843fcee8c25a455"
    sha256 cellar: :any, x86_64_linux:      "a238a53479419a4bb246cd6847ed49c362bd80bf74e33ffafae1e29fa51c93a2"
  end

  depends_on "libssh2"

  def install
    args = %W[
      --with-ssh2=shared,#{Utils::Path.formula_opt_prefix("libssh2")}
    ]
    Dir.chdir "ssh2-#{version}"
    inreplace "ssh2.c", "FG(default_socket_timeout)", "PG(default_socket_timeout)"
    safe_phpize
    system "./configure", "--prefix=#{prefix}", phpconfig, *args
    system "make"
    prefix.install "modules/#{extension}.so"
    write_config_file
    add_include_files
  end
end
