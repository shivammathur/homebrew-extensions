# typed: true
# frozen_string_literal: true

require File.expand_path("../Abstract/abstract-php-extension", __dir__)

# Class for Apcu Extension
class ApcuAT74 < AbstractPhpExtension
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
    manifest_sha256 "aa5350dd3218cebac1702a092c7929e0d8a7f1dd4ed1d2078c0013c67707446a"
    sha256 cellar: :any_skip_relocation, arm64_golden_gate: "a5fe6986bd2bc0a716ef756b7a86e1b7d6bbe26fe6bab2464d43c09cd14c721e"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:       "fa70d91f5b79595ff2d8785cf0c7cf621d4445a700b8c127e641234fa763f1b3"
    sha256 cellar: :any_skip_relocation, arm64_sequoia:     "08e27308186db0fe7ba0be5b3ac5c9f6f117947616e5394478eec2f27deb516d"
    sha256 cellar: :any,                 arm64_linux:       "426f9afa762aa53d36d2c34b88439572f00ab322d889600f723e6f513569934d"
    sha256 cellar: :any,                 x86_64_linux:      "adf096b5b668828edf0e60b3b7b0737ae38d108744ecb36018fb491045afb4a8"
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
