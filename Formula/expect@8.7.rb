# typed: true
# frozen_string_literal: true

require File.expand_path("../Abstract/abstract-php-extension", __dir__)

# Class for Expect Extension
class ExpectAT87 < AbstractPhpExtension
  init
  desc "Expect PHP extension"
  homepage "https://github.com/sibaz/pecl-expect"
  url "https://pecl.php.net/get/expect-0.4.0.tgz"
  sha256 "032ff2f92a9f95a2cb91d9e1c1b711c696e562ea57cdec8459954d8b0601d442"
  revision 3
  head "https://github.com/sibaz/pecl-expect.git", branch: "master"
  license "PHP-3.01"

  livecheck do
    url "https://pecl.php.net/rest/r/expect/allreleases.xml"
    regex(/<v>(\d+\.\d+\.\d+(?:\.\d+)?)(?=<)/i)
  end

  bottle do
    root_url "https://ghcr.io/v2/shivammathur/extensions"
    manifest_sha256 "8c0a73370418b8979ce0e64256f3d37c10c5f1aff03711a551f60090b1dfbb86"
    sha256 cellar: :any, arm64_golden_gate: "6d72202910903e56c5f963c385b1cecfa27da809b954e67497e31770c657f51e"
    sha256 cellar: :any, arm64_tahoe:       "c25a0c42cca1ce6dfba52a1afe891242a193d96d0286355927e6b1c6165d4849"
    sha256 cellar: :any, arm64_sequoia:     "c8dbe7d00ea7c34dbf3da0febdc86f2dfb28116e88f1d7c0da99ded245bcd1ff"
    sha256 cellar: :any, arm64_linux:       "2388757f61badd4c926f3d1459bc9aad9f1189bf7e5e49b531e546e92fc85694"
    sha256 cellar: :any, x86_64_linux:      "f1e3e43c6bdd1861eac2ae6018c1a78099107c036e0f2405eb103f1c1e5e2054"
  end

  depends_on "expect"
  depends_on "tcl-tk@8"

  def add_expect_lib
    expect_lib = Dir["#{Utils::Path.formula_opt_lib("homebrew/core/expect")}/expect*/libexpect*"].first
    lib.install_symlink expect_lib => "libexpect#{File.extname(expect_lib)}" if expect_lib
    ENV.append "LDFLAGS", "-L#{lib}"
  end

  def add_expect_headers
    headers = Dir["#{Utils::Path.formula_opt_include("tcl-tk@8")}/**/*.h"]
    (buildpath/"expect-#{version}/include").install_symlink headers unless headers.empty?
    ENV.append "CFLAGS", "-I#{buildpath}/expect-#{version}/include"
  end

  def install
    args = %W[
      --with-expect=shared,#{Utils::Path.formula_opt_prefix("expect")}
      --with-tcldir=#{Utils::Path.formula_opt_prefix("tcl-tk@8")}/lib
    ]
    add_expect_lib
    add_expect_headers
    Dir.chdir "expect-#{version}"
    inreplace "expect_fopen_wrapper.c", " TSRMLS_DC", ""
    inreplace "expect.c" do |s|
      s.gsub! " TSRMLS_CC", ""
      s.gsub! "ulong", "zend_ulong"
    end
    inreplace "expect.c", "zval_dtor", "zval_ptr_dtor_nogc"
    inreplace "expect.c", "WRONG_PARAM_COUNT;", "zend_wrong_param_count(); RETURN_THROWS();"
    safe_phpize
    system "./configure", "--prefix=#{prefix}", phpconfig, *args
    system "make"
    prefix.install "modules/#{extension}.so"
    write_config_file
    add_include_files
  end
end
