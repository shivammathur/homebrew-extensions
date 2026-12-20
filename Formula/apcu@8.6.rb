# typed: true
# frozen_string_literal: true

require File.expand_path("../Abstract/abstract-php-extension", __dir__)

# Class for Apcu Extension
class ApcuAT86 < AbstractPhpExtension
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
    manifest_sha256 "ee1669997d2e01c9dc96b4d7826d943a637a669967446beb89dc232273d11d46"
    sha256 cellar: :any_skip_relocation, arm64_golden_gate: "4bd7f8b68d3c6bc92c0254b37189cadfb2dfe7d65998c96c465d6d748637239a"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:       "a84d13f461bb6028e96a3d5488bd2b19501801d7425d99c643870639b939a05f"
    sha256 cellar: :any_skip_relocation, arm64_sequoia:     "a9b04f120b4a785475ffe9784d896e52077a52441d627b1e7f1298c772e91d17"
    sha256 cellar: :any,                 arm64_linux:       "41a9fa559409297fe03646e3f32d3e6d4c5569ab463ea8dc0d68315db92faf1c"
    sha256 cellar: :any,                 x86_64_linux:      "c73c9f22fe87a11cb35d9c9a24082292a78a6a5ed96fabd8af5ac770cb568fa5"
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
