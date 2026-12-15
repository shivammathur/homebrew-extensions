# typed: true
# frozen_string_literal: true

require File.expand_path("../Abstract/abstract-php-extension", __dir__)

# Class for Vips Extension
class VipsAT82 < AbstractPhpExtension
  init
  desc "Vips PHP extension"
  homepage "https://github.com/libvips/php-vips-ext"
  url "https://pecl.php.net/get/vips-1.0.13.tgz"
  sha256 "4e655843e5ee8150c927c10853dfa0d2a3b924bc2453ed8fb5e5a2a90e686f8f"
  revision 3
  head "https://github.com/libvips/php-vips-ext.git", branch: "master"
  license "MIT"

  livecheck do
    url "https://pecl.php.net/rest/r/vips/allreleases.xml"
    regex(/<v>(\d+\.\d+\.\d+(?:\.\d+)?)(?=<)/i)
  end

  bottle do
    root_url "https://ghcr.io/v2/shivammathur/extensions"
    manifest_sha256 "38a0989185d79f36b8f4315a285d533c7a44bbc39b725fc0508f4db272c12c01"
    sha256 cellar: :any, arm64_golden_gate: "43edbfb7aaee4ecf961740e9d480ad645c28713521be96b80bcce6f1e923aeed"
    sha256 cellar: :any, arm64_tahoe:       "ecc9bf9da6d92f4943eed7a503f69c3a0f1c3c9da68a4f775d207199e2cc2d1a"
    sha256 cellar: :any, arm64_sequoia:     "9d650265c6e2a8fa4a6ade09cdba74cff06911c17546edadf1d64afbec846968"
    sha256 cellar: :any, arm64_linux:       "52934cae412518d12602fa35cdc9086f9aa89e550bd91522a65576fb4357a79d"
    sha256 cellar: :any, x86_64_linux:      "fa8605f142600ffdf1023446d91c053771a2b739c415a4027fe3248510e67199"
  end

  depends_on "gettext"
  depends_on "glib"
  depends_on "vips"

  def install
    args = %W[
      --with-vips=#{Utils::Path.formula_opt_prefix("vips")}
    ]
    if stable?
      Dir.chdir "vips-#{version}"
      inreplace "vips.c", "vips_snprintf", "g_snprintf"
    end
    safe_phpize
    system "./configure", "--prefix=#{prefix}", phpconfig, *args
    system "make"
    prefix.install "modules/#{extension}.so"
    write_config_file
    add_include_files
  end

  test do
    assert_match "Vips library version", shell_output("#{formula_opt_bin(php_formula)}/php --ri vips")
  end
end
