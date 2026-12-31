# typed: true
# frozen_string_literal: true

require File.expand_path("../Abstract/abstract-php-extension", __dir__)

# Class for Brotli Extension
class BrotliAT87 < AbstractPhpExtension
  init
  desc "Brotli PHP extension"
  homepage "https://github.com/kjdev/php-ext-brotli"
  url "https://pecl.php.net/get/brotli-0.21.1.tgz"
  sha256 "33574094e39a433ede3570ba6fcf15d356fc3489abbda396f8cdac472338e1ce"
  revision 3
  head "https://github.com/kjdev/php-ext-brotli.git", branch: "master"
  license "MIT"

  livecheck do
    url "https://pecl.php.net/rest/r/brotli/allreleases.xml"
    regex(/<v>(\d+\.\d+\.\d+(?:\.\d+)?)(?=<)/i)
  end

  bottle do
    root_url "https://ghcr.io/v2/shivammathur/extensions"
    manifest_sha256 "2535075c5bbf9bdcd5a6d00b92ffa208a0fb121bae0ed6a9d46b96df312e8bca"
    sha256 cellar: :any, arm64_golden_gate: "b643f29306eb52776b9be9aa461282d110b30c0f4d62b8c23b2e7e0edd690f12"
    sha256 cellar: :any, arm64_tahoe:       "a1e20987178f71cc511ba79d682ad18407e7ec809a6f9386f2b75ffc9a00b35e"
    sha256 cellar: :any, arm64_sequoia:     "0d68acb26a9bee83d3879d9a7848d5392af25930f1e9b8f9b066ad7ca55b7ba2"
    sha256 cellar: :any, arm64_linux:       "0702fcc3d9f3dcd711c17262b1a9e6fa692d75c36fb81f993a5a2335152a8825"
    sha256 cellar: :any, x86_64_linux:      "a7f64d63502c606fe77a18584584a2800c40518b8e3653e84a1d003bbfaa4fe0"
  end

  depends_on "brotli"

  def install
    args = %W[
      --enable-brotli
      --with-libbrotli=#{Utils::Path.formula_opt_prefix("brotli")}
    ]
    Dir.chdir "brotli-#{version}"
    safe_phpize
    system "./configure", "--prefix=#{prefix}", phpconfig, *args
    system "make"
    prefix.install "modules/#{extension}.so"
    write_config_file
    add_include_files
  end
end
