# typed: true
# frozen_string_literal: true

require File.expand_path("../Abstract/abstract-php-extension", __dir__)

# Class for GRPC Extension
class GrpcAT72 < AbstractPhpExtension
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
    manifest_sha256 "92eda22a3fa670e2fe78cf6c98a946125b2aeedf7f91529b8044297f84c5c938"
    sha256 cellar: :any_skip_relocation, arm64_golden_gate: "db6d75508d405a502051602d71fd984d24b53ae457dffcddbdedf620b650e845"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:       "8ee92d886d4a30dd36f597e186517eddaf06f849ade8a59842bc1396f02e6916"
    sha256 cellar: :any_skip_relocation, arm64_sequoia:     "0618f98a5b66c8d902db0222410c3e24538e8623baf5a16b809d9b3c8cd053fc"
    sha256 cellar: :any,                 arm64_linux:       "7ca1c74fdda708d4cd91350372d0676bed7e412a45f8dc802349ad4ff035e5e7"
    sha256 cellar: :any,                 x86_64_linux:      "4deed32e1bc5307383ac745a27a0241d05248cf616131957bae6e44390d51a1e"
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
