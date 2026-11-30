# typed: true
# frozen_string_literal: true

require File.expand_path("../Abstract/abstract-php-extension", __dir__)

# Class for GRPC Extension
class GrpcAT83 < AbstractPhpExtension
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
    manifest_sha256 "61bf3aafd864e58d9339c4ff4bfa78907e1f5ed4eac23c37f1a997a1103d369a"
    sha256 cellar: :any_skip_relocation, arm64_golden_gate: "943d824359b47ad0eda71d67f5c8df065674abfa9afcd827162a134b48324d92"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:       "ffe44332374cac35818bfb65732c447beccc20a06119fd19a7b5f6f4ad156c84"
    sha256 cellar: :any_skip_relocation, arm64_sequoia:     "e80c111fb620c072c78f970412df4d4f09aae7de3c5bca63066c1911feb61c42"
    sha256 cellar: :any,                 arm64_linux:       "f77453d54719d51ef1427771df7bb7bd68623b97717de055b793ef23558fb39c"
    sha256 cellar: :any,                 x86_64_linux:      "c0e40c6bbf445dde599bbd10603c179cac59a89d00e0d48fe239af5c1f026008"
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
