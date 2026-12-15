# typed: true
# frozen_string_literal: true

require File.expand_path("../Abstract/abstract-php-extension", __dir__)

# Class for Vips Extension
class VipsAT87 < AbstractPhpExtension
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
    manifest_sha256 "3d04ea15b93706f6eddc65e0145ff707c2bc7e15fc2105a4bd03d411c0fbb78e"
    sha256 cellar: :any, arm64_golden_gate: "cf180bbeae08eece16528a1bb6d900da4331967691253d2873bae69f9e7d2298"
    sha256 cellar: :any, arm64_tahoe:       "dd9692bd4b9f6bd2d65c4081cc39d9988ef10a44b4bf22b08b55e314ee861617"
    sha256 cellar: :any, arm64_sequoia:     "056d0b204f3112fe68c599042bad38e6763a11083d54c4acdba754f6af96c9a8"
    sha256 cellar: :any, arm64_linux:       "5fda0a1143a1a371e8cca013e267fead5ffe2b179db0abd9c4b9b5066ea533e8"
    sha256 cellar: :any, x86_64_linux:      "5ab32e7c1425630e7fc53838df98200f2acb3f10a59a337b82963653e2f18962"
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
