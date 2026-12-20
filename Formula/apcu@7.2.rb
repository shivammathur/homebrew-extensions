# typed: true
# frozen_string_literal: true

require File.expand_path("../Abstract/abstract-php-extension", __dir__)

# Class for Apcu Extension
class ApcuAT72 < AbstractPhpExtension
  init
  desc "Apcu PHP extension"
  homepage "https://github.com/krakjoe/apcu"
  url "https://pecl.php.net/get/apcu-5.2.0.tgz"
  sha256 "3ee4330c8405c30f2befa8af0824d634cd8a08abf0393f999a56d2e44069281b"
  head "https://github.com/krakjoe/apcu.git", branch: "master"
  license "PHP-3.01"

  livecheck do
    url "https://pecl.php.net/rest/r/apcu/allreleases.xml"
    regex(/<v>(\d+\.\d+\.\d+(?:\.\d+)?)(?=<)/i)
  end

  bottle do
    root_url "https://ghcr.io/v2/shivammathur/extensions"
    manifest_sha256 "8e76188825f20ac2cb066cb93ee18bdae14a4f027c6df02b2b97b5bfa492f0a5"
    sha256 cellar: :any_skip_relocation, arm64_golden_gate: "5eb68455f469dd216b14203c257772eb9bde8b63aafb412735c35059911a81fd"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:       "eda5ef473669b37c98105d37ec77f4f7c1168e0b74bfa59ecf2383f0703fddf4"
    sha256 cellar: :any_skip_relocation, arm64_sequoia:     "95da635f96a7db3a4dbeb17f6c92bc7e49556e5c263e5fc08c86ccbf0f2fb3b8"
    sha256 cellar: :any,                 arm64_linux:       "9ac16dbb020af235a8781de25b974903b91d7d095f23cbfcdb004c84882224a3"
    sha256 cellar: :any,                 x86_64_linux:      "fd2c21a99c5f2b2ccbf9be77356139da601015e56ec62bace4cf1f2f0634289b"
  end

  def install
    Dir.chdir "apcu-#{version}"
    safe_phpize
    system "./configure", "--prefix=#{prefix}", phpconfig, "--enable-apcu"
    system "make"
    prefix.install "modules/#{extension}.so"
    write_config_file
    add_include_files
  end
end
