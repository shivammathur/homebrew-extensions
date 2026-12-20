# typed: true
# frozen_string_literal: true

require File.expand_path("../Abstract/abstract-php-extension", __dir__)

# Class for Apcu Extension
class ApcuAT84 < AbstractPhpExtension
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
    manifest_sha256 "00d3883edfd5b41a553ab38d7eed8bd4f3e2b7fc184a3cc50febcc9ba25cc574"
    sha256 cellar: :any_skip_relocation, arm64_golden_gate: "88a25d65c61394af400f1c80c99b37438910b9558d661f370481004285088971"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:       "8d3fa9d6aad60c656254ae23c870efbe3cc42e316461d8b95599e148b7281638"
    sha256 cellar: :any_skip_relocation, arm64_sequoia:     "817b9c6819b3c66be084e7c74d00b857f6114df93e88948e826e1d0d4a1f614a"
    sha256 cellar: :any,                 arm64_linux:       "adaad01e1cbc13e03be48252f4810cca48bb774ead77d5fe7175a4008ab51b02"
    sha256 cellar: :any,                 x86_64_linux:      "7f9d094a9d81c045e8bbd53f83e142f64d722bc1eca9995ac193e50f31f03167"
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
