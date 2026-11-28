# typed: true
# frozen_string_literal: true

require File.expand_path("../Abstract/abstract-php-extension", __dir__)

# Class for Phalcon5 Extension
class Phalcon5AT81 < AbstractPhpExtension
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
    manifest_sha256 "b3c56a1b05e2f5dc6f5ec3c57df645c441a103a82ed56ffb6f74453573520366"
    sha256 cellar: :any_skip_relocation, arm64_golden_gate: "f9351d22e78121ba07636ea86e150a0b08929924621d1ec7c639c34af2d52f73"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:       "bc7306e4adcae366ad8a1cb38e62d234a2de0abe6eda509244b1da13a1099d7c"
    sha256 cellar: :any_skip_relocation, arm64_sequoia:     "e4082e3d1449f94e5a7a3a5201d8ddc87563f115a74ef06b28fe44ade988bde1"
    sha256 cellar: :any,                 arm64_linux:       "b9f0c9e21b6da9d2e8a8d7ac2f19c239caf43f60794f444ccdffddeeb435b46b"
    sha256 cellar: :any,                 x86_64_linux:      "8005eeeb561d707ea50f9ac0cc137915d0658b713048f0c0ccade6826d3bfbf0"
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
