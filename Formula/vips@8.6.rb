# typed: true
# frozen_string_literal: true

require File.expand_path("../Abstract/abstract-php-extension", __dir__)

# Class for Vips Extension
class VipsAT86 < AbstractPhpExtension
  init
  desc "Vips PHP extension"
  homepage "https://github.com/libvips/php-vips-ext"
  url "https://pecl.php.net/get/vips-1.0.13.tgz"
  sha256 "4e655843e5ee8150c927c10853dfa0d2a3b924bc2453ed8fb5e5a2a90e686f8f"
  revision 6
  head "https://github.com/libvips/php-vips-ext.git", branch: "master"
  license "MIT"

  livecheck do
    url "https://pecl.php.net/rest/r/vips/allreleases.xml"
    regex(/<v>(\d+\.\d+\.\d+(?:\.\d+)?)(?=<)/i)
  end

  bottle do
    root_url "https://ghcr.io/v2/shivammathur/extensions"
    manifest_sha256 "33a15cb2da9ffdb33849f05f8f420d3dfbf77d686fd7a15a8c37cd251a11c7a4"
    sha256 cellar: :any, arm64_golden_gate: "6c2817fb646cbcb098d25a3ca38a6b8e633c7202d792be94105ee21c03d2bdd6"
    sha256 cellar: :any, arm64_tahoe:       "5bb50b598e46d03aeb9fb55f99a6da07c38932981f21a46eeba289187827ed95"
    sha256 cellar: :any, arm64_sequoia:     "2ea286d5b7491227956102d3ea510b910d17c790fa76346c78d490cc10834e16"
    sha256 cellar: :any, arm64_linux:       "0ea17d88839d3d568832ec1f4b54d64c7ca6e49ef8df4313825fe3d6c4ad6cac"
    sha256 cellar: :any, x86_64_linux:      "00b9fc6af7efdd6b864ee526b2bfb325422196fe906452744bbd60eed1e12fab"
  end

  depends_on "gettext"
  depends_on "glib"
  depends_on "vips"

  def install
    args = %W[
      --with-vips=#{Utils::Path.formula_opt_prefix("vips")}
    ]
    Dir.chdir "vips-#{version}" if stable?
    inreplace "vips.c" do |s|
      s.gsub! "vips_snprintf", "g_snprintf" if stable?
      s.gsub! "zval_dtor", "zval_ptr_dtor_nogc"
      s.gsub! "WRONG_PARAM_COUNT;", "zend_wrong_param_count(); RETURN_THROWS();"
      s.gsub! "zend_parse_parameter(0, call->argc - 1, &call->argv[call->argc - 1],\n" \
              "\t\t\t\"a\", &call->options) == FAILURE",
              "!zend_parse_arg_array(&call->argv[call->argc - 1], &call->options, false, false)"
      s.gsub! "zend_parse_parameter(0, 0, &argv[0], \n" \
              "\t\t\"s\", &operation_name, &operation_name_len) == FAILURE",
              "!zend_parse_arg_string(&argv[0], &operation_name, &operation_name_len, false, 0)"
      s.gsub! 'zend_parse_parameter(0, 1, &argv[1], "r!", &instance) == FAILURE',
              "!zend_parse_arg_resource(&argv[1], &instance, true)"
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
