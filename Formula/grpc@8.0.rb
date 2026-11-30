# typed: true
# frozen_string_literal: true

require File.expand_path("../Abstract/abstract-php-extension", __dir__)

# Class for GRPC Extension
class GrpcAT80 < AbstractPhpExtension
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
    manifest_sha256 "98d87767af279e54d3c983ddb9e03a9ddaf27386efdbaf11d096c0aaf8796e2b"
    sha256 cellar: :any_skip_relocation, arm64_golden_gate: "bac842b38d4f2cb344fa842b4d76ae2a92e64e873a55122f693050efe782bdba"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:       "0593e179b0766a899d8acf1ccbc112eafc0efdce29946712269ef2e6a6af22fa"
    sha256 cellar: :any_skip_relocation, arm64_sequoia:     "394bf04312960a5f6062df2e1b927cd2ffca83620469bd1218f66e39d2f91ba0"
    sha256 cellar: :any,                 arm64_linux:       "05c1f0535110afc339f812c36c0364cc3cfdf90a5f118c7edb87055dd71a9174"
    sha256 cellar: :any,                 x86_64_linux:      "c68566f528ca28fabebe97d3a2b9953d8248c865bb58a69e2715f73c09c20987"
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
