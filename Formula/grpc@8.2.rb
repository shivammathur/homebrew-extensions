# typed: true
# frozen_string_literal: true

require File.expand_path("../Abstract/abstract-php-extension", __dir__)

# Class for GRPC Extension
class GrpcAT82 < AbstractPhpExtension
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
    manifest_sha256 "0d22af73e6655bc231edcc38887c52ae14578b2d2ba7785e63a63a96cce86117"
    sha256 cellar: :any_skip_relocation, arm64_golden_gate: "c4653f09916b3797b5605c2eba508985e8974a962c3826a2a88947350a456200"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:       "1331518f2b378fb80c43e6b724ccb87c3201f27c092f911394195dfb6da686d1"
    sha256 cellar: :any_skip_relocation, arm64_sequoia:     "04164ae226f90e8a26d7db98c1f8a24a5d4505500d3c54e34c65a0dbba04d388"
    sha256 cellar: :any,                 arm64_linux:       "ca3f4308b60e7604a52902681cd46c19963300d6bea584ea66992fb5cd50249a"
    sha256 cellar: :any,                 x86_64_linux:      "d106c885e6661550cf82ea0575cf57c9072022b72a70e0751e72314206d4cfd6"
  end

  depends_on "grpc"

  def install
    Dir.chdir "grpc-#{version}"
    patch_spl_symbols
    safe_phpize
    system "./configure", "--enable-grpc"
    system "make"
    prefix.install "modules/#{extension}.so"
    write_config_file
  end
end
