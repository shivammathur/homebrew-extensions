# typed: true
# frozen_string_literal: true

require File.expand_path("../Abstract/abstract-php-extension", __dir__)

# Class for Yaml Extension
class YamlAT87 < AbstractPhpExtension
  init
  desc "Yaml PHP extension"
  homepage "https://github.com/php/pecl-file_formats-yaml"
  url "https://pecl.php.net/get/yaml-2.3.0.tgz"
  sha256 "bc8404807a3a4dc896b310af21a7f8063aa238424ff77f27eb6ffa88b5874b8a"
  revision 4
  head "https://github.com/php/pecl-file_formats-yaml.git", branch: "php7"
  license "PHP-3.01"

  livecheck do
    url "https://pecl.php.net/rest/r/yaml/allreleases.xml"
    regex(/<v>(\d+\.\d+\.\d+(?:\.\d+)?)(?=<)/i)
  end

  bottle do
    root_url "https://ghcr.io/v2/shivammathur/extensions"
    manifest_sha256 "e729612835b69c5cacefdfffb13082ba39d4d15deb76f5339966142f87940bd2"
    sha256 cellar: :any, arm64_golden_gate: "27ad2eb777fe300498a3da73d9c8020ab326c080fcae8ebef60a74156b443ace"
    sha256 cellar: :any, arm64_tahoe:       "14202356eaf438299c24641d0aeb8f82ce6578c31b4f98de2b92a6ecd3956c4c"
    sha256 cellar: :any, arm64_sequoia:     "21924f549aaf7fed79f359b22edab64c30a457eaed2812e0f95b3b3a727bb3d0"
    sha256 cellar: :any, arm64_linux:       "70d73041f2f17d68e1c482aa266f135c6611ce98ddffa76210f0ce0e839f2547"
    sha256 cellar: :any, x86_64_linux:      "8129d02bc96cbb1959db13b36476074cf14a49cc5781e63b0c84b167163c9a5d"
  end

  depends_on "libyaml"

  def install
    args = %W[
      --with-yaml=#{Utils::Path.formula_opt_prefix("libyaml")}
    ]
    Dir.chdir "yaml-#{version}"
    # PHP 8.7 removed ZEND_RETURN_VALUE; arginfo uses 0 for return-by-value.
    inreplace "yaml.c", "ZEND_RETURN_VALUE", "0"
    inreplace "detect.c", "ZEND_ATOL(*lval, buf)", "*lval = ZEND_ATOL(buf)"
    %w[
      yaml.c
      parse.c
    ].each do |f|
      inreplace f, "zval_dtor", "zval_ptr_dtor_nogc"
    end
    safe_phpize
    system "./configure", "--prefix=#{prefix}", phpconfig, *args
    system "make"
    prefix.install "modules/#{extension}.so"
    write_config_file
    add_include_files
  end
end
