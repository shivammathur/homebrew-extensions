# typed: true
# frozen_string_literal: true

require File.expand_path("../Abstract/abstract-php-extension", __dir__)

# Class for Pdo Firebird Extension
class PdoFirebirdAT70 < AbstractPhpExtension
  init
  desc "PDO Firebird PHP extension"
  homepage "https://github.com/php/php-src"
  url "https://github.com/shivammathur/php-src-backports/archive/a77ca9178c2ab613e3503ca9cf42327fa737b040.tar.gz"
  version "7.0.33"
  sha256 "a54d091ca0b5959b52ae330fc2a27e5563c772fe172ca4c582e572c67917b158"
  license "PHP-3.01"

  bottle do
    root_url "https://ghcr.io/v2/shivammathur/extensions"
    rebuild 7
    manifest_sha256 "928969dc623008ac41382e4e68367b14a959c7aadb229b7efad5cb49b961c451"
    sha256 cellar: :any, arm64_golden_gate: "5b0f784abbd69bdfa2f0a14ff1865ba1c3b9a536dca04d4476be0bf2f07b2e98"
    sha256 cellar: :any, arm64_tahoe:       "66f87021678144c4173c2e05fb6ddeb89a078cd3914d006d62d27b719a2ad13e"
    sha256 cellar: :any, arm64_sequoia:     "7248148c9e6296704ffc418f0143494fa7fdb50b1504b03b23a3804e936a87dc"
    sha256 cellar: :any, arm64_linux:       "d75d71a7a71d498a6985bf4f9f7427c6ef0a073a9cc38c46df057e9127ca0d01"
    sha256 cellar: :any, x86_64_linux:      "636b4a11b66dccadd907b410eced67325697c7010fc1550df36677a4af9e2650"
  end

  depends_on "shivammathur/extensions/firebird-client@3"

  def install
    fb_prefix = Utils::Path.formula_opt_prefix("shivammathur/extensions/firebird-client@3")
    args = %W[
      --with-pdo-firebird=shared,#{fb_prefix}
    ]
    Dir.chdir buildpath/"ext/pdo_firebird" do
      safe_phpize
      ENV.append "CFLAGS", "-Wno-incompatible-function-pointer-types"
      system "./configure", "--prefix=#{prefix}", phpconfig, *args
      system "make"
      prefix.install "modules/#{extension}.so"
      write_config_file
      add_include_files
    end
  end
end
