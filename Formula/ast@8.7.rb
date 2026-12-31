# typed: true
# frozen_string_literal: true

require File.expand_path("../Abstract/abstract-php-extension", __dir__)

# Class for Ast Extension
class AstAT87 < AbstractPhpExtension
  init
  desc "Ast PHP extension"
  homepage "https://github.com/nikic/php-ast"
  url "https://pecl.php.net/get/ast-1.1.4.tgz"
  sha256 "28728fb8bfd8b0eddccd241f92f0be0a45d83250e5a0cd6e1876c0c533ab3658"
  revision 3
  head "https://github.com/nikic/php-ast.git", branch: "master"
  license "BSD-3-Clause"

  livecheck do
    url "https://pecl.php.net/rest/r/ast/allreleases.xml"
    regex(/<v>(\d+\.\d+\.\d+(?:\.\d+)?)(?=<)/i)
  end

  bottle do
    root_url "https://ghcr.io/v2/shivammathur/extensions"
    manifest_sha256 "f016af09445e3e3e4465ee6e6646c8753207e7ca66c8e4db9784e934f587224f"
    sha256 cellar: :any_skip_relocation, arm64_golden_gate: "3114cda4f22e0adf6ce6f46ef5209df497bd2fee229f86b053565d961a0ed0d2"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:       "8c5f9184e3b9b67c944f2058383dc696ced7e33ab3d40e0700a71e19874f88ed"
    sha256 cellar: :any_skip_relocation, arm64_sequoia:     "68e1569e202c8d1c257c9e3f6524d96ea6e20e096a99209575e94f6b1e67e5d9"
    sha256 cellar: :any,                 arm64_linux:       "cbeb4fad73f99c4a98cfca268e1108282da9fe2c460a4c5553b65ae17abd48a4"
    sha256 cellar: :any,                 x86_64_linux:      "348e7f21e4876606a2fd732f7abf0237435639dd4607ab3c625bc389653e4022"
  end

  def install
    Dir.chdir "ast-#{version}"
    %w[ast.c ast_data.c].each do |f|
      inreplace f, "ZEND_AST_METHOD_REFERENCE", "ZEND_AST_TRAIT_METHOD_REFERENCE"
    end
    inreplace "ast.c", "zend_parse_parameters_throw", "zend_parse_parameters"
    inreplace "ast.c", "ZEND_PARSE_PARAMS_THROW", "0"
    inreplace "ast.c", "EMPTY_SWITCH_DEFAULT_CASE()", "default: ZEND_UNREACHABLE();"
    safe_phpize
    system "./configure", "--prefix=#{prefix}", phpconfig, "--enable-ast"
    system "make"
    prefix.install "modules/#{extension}.so"
    write_config_file
    add_include_files
  end
end
