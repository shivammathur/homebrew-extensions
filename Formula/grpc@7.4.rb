# typed: true
# frozen_string_literal: true

require File.expand_path("../Abstract/abstract-php-extension", __dir__)

# Class for GRPC Extension
class GrpcAT74 < AbstractPhpExtension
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
    manifest_sha256 "b88505a6e8f69963ace557f72ee34583baac4b1f25719f3dcc4fb0d7d7db81a7"
    sha256 cellar: :any_skip_relocation, arm64_golden_gate: "0ade9a3f54344f8208802a0e3ffb431f24585bf04ba7d36016848f1cb14a5d03"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:       "d6c5a67228a23bd9b9ad1e340e0af91aa8ea11033c5195f1784dcd819aac8d16"
    sha256 cellar: :any_skip_relocation, arm64_sequoia:     "a4a42892fcb76aa90e66c47603d3e7639d8604bc16d0f9665deb61c13e91ab68"
    sha256 cellar: :any,                 arm64_linux:       "a13e7cf8d755a89248e5b18cd03382af3b7e7a6f6885b5c8736b968489b991c0"
    sha256 cellar: :any,                 x86_64_linux:      "622c0979883efa9d0187c0bf3d174ff1e276672c22afac6a0b2469b5fe3bff99"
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
