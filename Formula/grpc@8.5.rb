# typed: true
# frozen_string_literal: true

require File.expand_path("../Abstract/abstract-php-extension", __dir__)

# Class for GRPC Extension
class GrpcAT85 < AbstractPhpExtension
  init
  desc "gRPC PHP extension"
  homepage "https://github.com/grpc/grpc"
  url "https://pecl.php.net/get/grpc-1.86.1.tgz"
  sha256 "53f6c04acb54089b625086158cf388fd38320623c0aa131768e8668f6d2d063f"
  head "https://github.com/grpc/grpc.git", branch: "master"
  license "Apache-2.0"

  livecheck do
    url "https://pecl.php.net/rest/r/grpc/allreleases.xml"
    regex(/<v>(\d+\.\d+\.\d+(?:\.\d+)?)(?=<)/i)
  end

  bottle do
    root_url "https://ghcr.io/v2/shivammathur/extensions"
    manifest_sha256 "50bdfddb1207b65986c9e96c943d12b8028211f544511cb35ed4baefd6563d9f"
    sha256 cellar: :any_skip_relocation, arm64_golden_gate: "6963807bf101f865ee1c291b349acd6b30a2534925c479309664640904640cf8"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:       "52495ea9f4d239f9e27b5197039833961f2f5fa3c0dea64c3b577c6f90e55fd3"
    sha256 cellar: :any_skip_relocation, arm64_sequoia:     "be18b8956a81bbea9ec8c2c25f6b2f7fec864f1ff278070df3efddd31472eecd"
    sha256 cellar: :any,                 arm64_linux:       "c1df93a7f633d8b38d79517bee10e715f3989e5c3e9a5a5f0f7d1082eef0ef29"
    sha256 cellar: :any,                 x86_64_linux:      "867f52ebef5de7a2206996f708544a885abbbbf0aa1c7b587407c3b12034fb3b"
  end

  depends_on "grpc"

  def install
    Dir.chdir "grpc-#{version}"
    patch_spl_symbols
    inreplace "src/php/ext/grpc/call.c", "zend_exception_get_default(TSRMLS_C)", "zend_ce_exception"
    safe_phpize
    system "./configure", "--enable-grpc"
    system "make"
    prefix.install "modules/#{extension}.so"
    write_config_file
  end
end
