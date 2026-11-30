# typed: true
# frozen_string_literal: true

require File.expand_path("../Abstract/abstract-php-extension", __dir__)

# Class for GRPC Extension
class GrpcAT85 < AbstractPhpExtension
  init
  desc "gRPC PHP extension"
  homepage "https://github.com/grpc/grpc"
  url "https://pecl.php.net/get/grpc-1.86.0.tgz"
  sha256 "7a77368c2d056779c53d7e3446f704ca05db508fc12abff9bdfb184267950717"
  head "https://github.com/grpc/grpc.git", branch: "master"
  license "Apache-2.0"

  livecheck do
    url "https://pecl.php.net/rest/r/grpc/allreleases.xml"
    regex(/<v>(\d+\.\d+\.\d+(?:\.\d+)?)(?=<)/i)
  end

  bottle do
    root_url "https://ghcr.io/v2/shivammathur/extensions"
    manifest_sha256 "c5100cd3d0c80684b7fe1bc3dd6ace215bb952071c8c8fc585c6ff8760ec6fc3"
    sha256 cellar: :any_skip_relocation, arm64_golden_gate: "f01da4efd4bb3618b13b6604d46dcb82b5b9037ae93d52ea3a7fd138f204d7be"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:       "5143098e2a51ba405eba687580bb79ea267fd0e3e3d7dbfcc4b16c7f4684c11d"
    sha256 cellar: :any_skip_relocation, arm64_sequoia:     "273d96166b60ee46f07faa80a4f09130749a48ffb7494e25ede46d33dbca14b7"
    sha256 cellar: :any,                 arm64_linux:       "acd7c91c9db0ed7b601ac1bac555b29b720e5f5e7cd96c7bd323a7e8b644cac6"
    sha256 cellar: :any,                 x86_64_linux:      "87490fee48607df912f79b7adcb36f65a91b5fe84bc732403854cc53b3a51931"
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
