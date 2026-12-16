# typed: true
# frozen_string_literal: true

require File.expand_path("../Abstract/abstract-php-extension", __dir__)

# Class for GRPC Extension
class GrpcAT72 < AbstractPhpExtension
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
    manifest_sha256 "ba6f1987a9c29f5a8736ae76c608250a88969e6feebfb0278e9fc8fdc528a1af"
    sha256 cellar: :any_skip_relocation, arm64_golden_gate: "02f821f4aae5d59d8957290db1e62cc66d358bd5419a724735622640b029514a"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:       "adaa4d25edac0eb7541a25b65b0859f8d6c21e4e78a319018557caa91dd40bda"
    sha256 cellar: :any_skip_relocation, arm64_sequoia:     "5624654020e7cfa042829b0dfec6483c8b07d150ea8aa878c08e7cdf0eb044d1"
    sha256 cellar: :any,                 arm64_linux:       "524a672c4623d386429e2b9c5afdf5ce649f1ca52bd86b5990ef7d2eb41b786c"
    sha256 cellar: :any,                 x86_64_linux:      "a097b87c8c2975f4f70132ffe05ed611d1665b47c81b13e174a6e2e647919f74"
  end

  depends_on "grpc"

  def install
    Dir.chdir "grpc-#{version}"
    safe_phpize
    system "./configure", "--enable-grpc"
    system "make"
    prefix.install "modules/#{extension}.so"
    write_config_file
  end
end
