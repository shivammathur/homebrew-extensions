# typed: true
# frozen_string_literal: true

require File.expand_path("../Abstract/abstract-php-extension", __dir__)

# Class for GRPC Extension
class GrpcAT82 < AbstractPhpExtension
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
    manifest_sha256 "26c008ff4adcc52cf65e8045913382bbe4c0403e5c1381b5c431c35bcf3677a6"
    sha256 cellar: :any_skip_relocation, arm64_golden_gate: "2325229fae375a20b67c6bc024d89352fe674f720e21a05e7276231421681a55"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:       "fb9f8066e57b9cd9a5e0671dea86f1eddc52d8e1e7d98fd1b7161d76ab16568b"
    sha256 cellar: :any_skip_relocation, arm64_sequoia:     "661496983b3c96764c4f7e3418b75a05c207eec3dcc261d88c94ef552111d09c"
    sha256 cellar: :any,                 arm64_linux:       "e3a00cb1997c3da8c7e06aac84fd747f329f182494f7a9e2cff64e526f0ceaeb"
    sha256 cellar: :any,                 x86_64_linux:      "f92a96bac505b5d928ffbd8747a4f1b7b0f03a3a694bf108cf8f6d298970a2ab"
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
