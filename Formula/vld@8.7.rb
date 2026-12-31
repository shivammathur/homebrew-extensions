# typed: false
# frozen_string_literal: true

require File.expand_path("../Abstract/abstract-php-extension", __dir__)

# Class for Vld Extension
class VldAT87 < AbstractPhpExtension
  init
  desc "Vld PHP extension"
  homepage "https://github.com/derickr/vld"
  url "https://github.com/derickr/vld/archive/0.19.1.tar.gz"
  sha256 "bfaf2ba7bdb11663bd9364096daa246fa4bfb1dec1eed9fa53ed9a8d5ed1f647"
  revision 3
  head "https://github.com/derickr/vld.git", branch: "master"
  license "BSD-2-Clause"

  livecheck do
    url :stable
    regex(/^v?(\d+(?:\.\d+)+)$/i)
  end

  bottle do
    root_url "https://ghcr.io/v2/shivammathur/extensions"
    manifest_sha256 "add8a599e85f262de8c5f89bb0da3f1430b5b51c5db8163408743e220f39b087"
    sha256 cellar: :any_skip_relocation, arm64_golden_gate: "41a1ece5cdf806e4fad12920a8758a607bd3fb6a51c0066ed7087c20fc0edc51"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:       "53145b135faf87e2bd998d2e83cc043455d302431d0714c5e5161df5c683b2e5"
    sha256 cellar: :any_skip_relocation, arm64_sequoia:     "5f1c8e6f8f95866c9584f9152f5918e977fa4fad042a6ca98b57e0acf3cef1f9"
    sha256 cellar: :any,                 arm64_linux:       "e9f0443a2c3c611f3b49ddde79ab7d294f7cee7916492e7ce3fa66157cb6782f"
    sha256 cellar: :any,                 x86_64_linux:      "b445332f841284b069a18c4ce63430ec8960107174f3c19478d6539cd43e9ea3"
  end

  def install
    inreplace "srm_oparray.c", '{ "DECLARE_ATTRIBUTED_CONST", ALL_USED },', <<~EOS.chomp
      { "DECLARE_ATTRIBUTED_CONST", ALL_USED },
      { "TYPE_ASSERT", ALL_USED },
      { "CALLABLE_CONVERT_PARTIAL", ALL_USED },
      { "SEND_PLACEHOLDER", OP2_USED },
    EOS
    safe_phpize
    system "./configure", "--prefix=#{prefix}", phpconfig, "--enable-vld"
    system "make"
    prefix.install "modules/#{extension}.so"
    write_config_file
    add_include_files
  end

  test do
    (testpath/"partial.php").write <<~PHP
      <?php
      function add(int $a, int $b): int { return $a + $b; }
      $inc = add(?, 1);
      $values = array_map(add(?, 1), [1, 2, 3]);
      if ($inc(5) !== 6 || $values !== [2, 3, 4]) { exit(1); }
      echo "partial application OK\n";
    PHP
    output = shell_output("#{formula_opt_bin(php_formula)}/php -n -d extension=#{prefix}/vld.so " \
                          "-d vld.active=1 -d vld.execute=1 #{testpath}/partial.php 2>&1")
    assert_match "partial application OK", output
    assert_match "TYPE_ASSERT", output
    assert_match "CALLABLE_CONVERT_PARTIAL", output
    assert_match "SEND_PLACEHOLDER", output
  end
end
