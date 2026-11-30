# typed: true
# frozen_string_literal: true

require File.expand_path("../Abstract/abstract-php-extension", __dir__)

# Class for GRPC Extension
class GrpcAT73 < AbstractPhpExtension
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
    manifest_sha256 "d109fdc7adfa599d8b6296509bf662737de8da91a88039a3c2176dcc0915a965"
    sha256 cellar: :any_skip_relocation, arm64_golden_gate: "084e25879a10c93a270bee81e32cb419af2df4ee3004f19158ade8227c725d63"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:       "1918cd5d8a7c938f1d7af33ef2cbb8ec112fe37913f22df109f48ea4c14a74b7"
    sha256 cellar: :any_skip_relocation, arm64_sequoia:     "cd2751684928c354ba46a049b330036043db867f1691f4b2f3d1b54e94001874"
    sha256 cellar: :any,                 arm64_linux:       "abbc82d13e2088d60cd2f99dc20cfb7ba5a67fffd8ec3e25a9304c8445ca0009"
    sha256 cellar: :any,                 x86_64_linux:      "faa626c8480becd9f82063def5576dd9a097b391bfb6e28eba4ba4c4b5614224"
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
