# typed: true
# frozen_string_literal: true

require File.expand_path("../Abstract/abstract-php-extension", __dir__)

# Class for Apcu Extension
class ApcuAT82 < AbstractPhpExtension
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
    manifest_sha256 "f1bfbe89b8662f27e0a800e1e8dfce82d160b3da8e4ee1766e222655a982ad78"
    sha256 cellar: :any_skip_relocation, arm64_golden_gate: "1c8a48e09b8a2452b13c39229483df60cb066507069ff2940affe21181ea573e"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:       "55eafab75020499dc87245e97fc06a84e122779ffe0e63601d63a2cc878ebc99"
    sha256 cellar: :any_skip_relocation, arm64_sequoia:     "4272bdc6c765a78ee7dfea681b87a3d1d6178cef49e4c26dca4695727ebee639"
    sha256 cellar: :any,                 arm64_linux:       "6c3185b9e4f4e6fddb88b71a07d402464326b23624f5fb5d16fb713b798253e5"
    sha256 cellar: :any,                 x86_64_linux:      "f8c41417eb4958bfe6ec788d342b73e11565c527cad00d4c69ab1d6132748813"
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
