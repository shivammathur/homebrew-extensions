# typed: true
# frozen_string_literal: true

require File.expand_path("../Abstract/abstract-php-extension", __dir__)

# Class for Msgpack Extension
class MsgpackAT70 < AbstractPhpExtension
  init
  desc "Msgpack PHP extension"
  homepage "https://github.com/msgpack/msgpack-php"
  url "https://pecl.php.net/get/msgpack-3.0.2.tgz"
  sha256 "ed1493e7148da6397c36c4f93df1c34073ff9ab43c9e156ccbdcb3d906d05d1e"
  compatibility_version 1
  head "https://github.com/msgpack/msgpack-php.git", branch: "master"
  license "BSD-3-Clause"

  livecheck do
    url "https://pecl.php.net/rest/r/msgpack/allreleases.xml"
    regex(/<v>(\d+\.\d+\.\d+(?:\.\d+)?)(?=<)/i)
  end

  bottle do
    root_url "https://ghcr.io/v2/shivammathur/extensions"
    manifest_sha256 "834918032e3589d8e4e943a4212151a083fd9883e2cdf0a56e2428ca835d15b6"
    sha256 cellar: :any_skip_relocation, arm64_golden_gate: "efc80c65918b3b2cc23caacbdf73c9a31dca46b7c40a09ec3f832f2c7d22b0c8"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:       "6570f936e3b0cab3b7057889f4628c512bf654a9732621ee9d09872d9f2f4291"
    sha256 cellar: :any_skip_relocation, arm64_sequoia:     "54868096b724ff10b6bc72d158c0ce7670b9e21ca176d1950e73e42b96445a14"
    sha256 cellar: :any,                 arm64_linux:       "28073c028b777398f516d3905c2701120900fe7e13f34a50cfb4e17a8ed27bd8"
    sha256 cellar: :any,                 x86_64_linux:      "06f347b94dbe32ee93c29ef017e8e4d690b20c7d969fc91e45bb6d596799fc2b"
  end

  def install
    Dir.chdir "msgpack-#{version}"
    safe_phpize
    system "./configure", "--prefix=#{prefix}", phpconfig, "--with-msgpack"
    system "make"
    prefix.install "modules/#{extension}.so"
    write_config_file
    add_include_files
  end
end
