# typed: true
# frozen_string_literal: true

require File.expand_path("../Abstract/abstract-php-extension", __dir__)

# Class for GRPC Extension
class GrpcAT80 < AbstractPhpExtension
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
    manifest_sha256 "0f0077411565f9dfe953fc2af331f013015d00909f2fe47fa146a25c032fdbbb"
    sha256 cellar: :any_skip_relocation, arm64_golden_gate: "8af3757c7662ce0c929c0e8fd2987c445d5f5cfc8832917448b1129d5ae17860"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:       "be57aa1a74ba937a6fb2b95e6522565faf7198f5cf57c6a68640b48f340661c5"
    sha256 cellar: :any_skip_relocation, arm64_sequoia:     "2539c2f2612efa18809bd969e72048efb9c66325dfc31c1e4ef179193e28f113"
    sha256 cellar: :any,                 arm64_linux:       "07b5cd33d2c4af8fe98efe3e59705e08fb938dd064d3eca954eaca5bbc9a266d"
    sha256 cellar: :any,                 x86_64_linux:      "6879dc8ecbd6815b4010fbdcc885b4f2717abf1f9db05c22e624d54072ace181"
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
