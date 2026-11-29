# typed: true
# frozen_string_literal: true

require File.expand_path("../Abstract/abstract-php-extension", __dir__)

# Class for Phalcon5 Extension
class Phalcon5AT83 < AbstractPhpExtension
  init
  desc "Phalcon5 PHP extension"
  homepage "https://github.com/phalcon/cphalcon"
  url "https://pecl.php.net/get/phalcon-5.24.1.tgz"
  sha256 "9f27d7655ec97d67aa1b7da708061cb3f64966e6cf2ae06fdc4cdc838f71b5c3"
  head "https://github.com/phalcon/cphalcon.git", branch: "master"
  license "BSD-3-Clause"

  livecheck do
    url "https://pecl.php.net/rest/r/phalcon/allreleases.xml"
    regex(/<v>(\d+\.\d+\.\d+(?:\.\d+)?)(?=<)/i)
  end

  bottle do
    root_url "https://ghcr.io/v2/shivammathur/extensions"
    manifest_sha256 "ee8fcb97418873a5b2418804331021f1983da2462ebddad403983714669bc1e1"
    sha256 cellar: :any_skip_relocation, arm64_golden_gate: "4db0d77422f221cd2380be3ee231aa66882fd466c8fa8e133cb0f08a894c74b0"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:       "279ad936c218a49889781e0b786f0830a730024ae1e57ba53a9b10fbfda4077c"
    sha256 cellar: :any_skip_relocation, arm64_sequoia:     "684454c0bd0deeefdd98081f93f24030a930bd2eb13092d26e4ae81c349b156f"
    sha256 cellar: :any,                 arm64_linux:       "08139ef7e3e6251afc484f968565c9d83f7f433c866bef75d91b2e15db14f1a3"
    sha256 cellar: :any,                 x86_64_linux:      "539ce150dbae4f91a33044ed77763447c57408aa7bd562184874ccf32ca1eca1"
  end

  depends_on "pcre"

  def install
    Dir.chdir "phalcon-#{version}"
    safe_phpize
    system "./configure", "--prefix=#{prefix}", phpconfig, "--enable-phalcon"
    system "make"
    prefix.install "modules/#{extension}.so"
    write_config_file
    add_include_files
  end
end
