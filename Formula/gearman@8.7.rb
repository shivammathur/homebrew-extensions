# typed: true
# frozen_string_literal: true

require File.expand_path("../Abstract/abstract-php-extension", __dir__)

# Class for Gearman Extension
class GearmanAT87 < AbstractPhpExtension
  init
  desc "Gearman PHP extension"
  homepage "https://github.com/php/pecl-networking-gearman"
  url "https://pecl.php.net/get/gearman-2.2.1.tgz"
  sha256 "b9f826c90c87e6abd74cc3a73132c025c03e4bd2ae4360c4edc822ff651d694d"
  revision 3
  head "https://github.com/php/pecl-networking-gearman.git", branch: "master"
  license "PHP-3.01"

  livecheck do
    url "https://pecl.php.net/rest/r/gearman/allreleases.xml"
    regex(/<v>(\d+\.\d+\.\d+(?:\.\d+)?)(?=<)/i)
  end

  bottle do
    root_url "https://ghcr.io/v2/shivammathur/extensions"
    manifest_sha256 "8de7bae14559768bfba532fb1b8006ac266b725f2dedfebb137e00e34aadd92b"
    sha256 cellar: :any, arm64_golden_gate: "ed32f5166acdf5feb132ff5f85bc3f7422498f1efd460b95920b4968fa655307"
    sha256 cellar: :any, arm64_tahoe:       "a090ade385fc7166f92a9eba2e16c8a8740277772263021efb6fc6599465a3dc"
    sha256 cellar: :any, arm64_sequoia:     "44ec7d14853c71fe619ada07b0632b1d3e87711990cf8a6d290524caa7cad901"
    sha256 cellar: :any, arm64_linux:       "a124416ba0e1d0164f9b144b6459c361c2aa0ece521676c4d5435efb44b43a89"
    sha256 cellar: :any, x86_64_linux:      "85856cd4a34043085b0ac3a1b3c7bc6aa2cc23aaf1e0378fcf11490897ac90c3"
  end

  depends_on "gearman"

  def install
    args = %W[
      --with-gearman=#{Utils::Path.formula_opt_prefix("gearman")}
    ]
    Dir.chdir "gearman-#{version}"
    if File.read("php_gearman.c").include?("zend_exception_get_default()")
      inreplace("php_gearman.c") { |s| s.gsub! "zend_exception_get_default()", "zend_ce_exception" }
    end
    inreplace %w[
      php_gearman.c
      php_gearman_client.c
      php_gearman_job.c
      php_gearman_task.c
      php_gearman_worker.c
    ], "XtOffsetOf", "offsetof"
    safe_phpize
    system "./configure", "--prefix=#{prefix}", phpconfig, *args
    system "make"
    prefix.install "modules/#{extension}.so"
    write_config_file
    add_include_files
  end
end
