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
  revision 7
  head "https://github.com/libvips/php-vips-ext.git", branch: "master"
  license "MIT"

  livecheck do
    url "https://pecl.php.net/rest/r/vips/allreleases.xml"
    regex(/<v>(\d+\.\d+\.\d+(?:\.\d+)?)(?=<)/i)
  end

  bottle do
    root_url "https://ghcr.io/v2/shivammathur/extensions"
    manifest_sha256 "624357fd0097297375faad3a8050a6aac51057a3af73a0df8fbc8c78c1b3af51"
    sha256 cellar: :any, arm64_golden_gate: "3f5130424a66ff86d1d503d9f7eac6f7da8171c21a1bd0346293fab3c1ed318d"
    sha256 cellar: :any, arm64_tahoe:       "44cf5752fa18c93d035aa4740bef3e979837aac983d6e3606e26317ab58e661b"
    sha256 cellar: :any, arm64_sequoia:     "8f7dac789e3f298b05ec76d47ef52f345334a8109e82a288bf63217a075600c9"
    sha256 cellar: :any, arm64_linux:       "7fd9cdbd77f4ae68f508c97dc9e8045fd36894fb52bc95e6ea69e2f81612c293"
    sha256 cellar: :any, x86_64_linux:      "3f3a1cf839c2cc5589b42836d3cf75c2083f2d5c97e52d415c3c01160e8f48e0"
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
