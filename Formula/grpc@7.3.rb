# typed: true
# frozen_string_literal: true

require File.expand_path("../Abstract/abstract-php-extension", __dir__)

# Class for GRPC Extension
class GrpcAT73 < AbstractPhpExtension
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
    manifest_sha256 "d177b6d10e06f9e7c61842489fbfb9eb79f7a220cfbb894d8e213b843e002dbe"
    sha256 cellar: :any_skip_relocation, arm64_golden_gate: "1f26dc25212a01d0ab707a793cd4b669c8b46603ec824624665fc786731fe9c5"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:       "4540bf2e92447ec10cb8c819699678b467016aa65d73a46d960cc91833d1d7b5"
    sha256 cellar: :any_skip_relocation, arm64_sequoia:     "cf20fef3b380a9fa1ccdd5c8afd108ca04988486debd83f77ffb0a3d349a998c"
    sha256 cellar: :any,                 arm64_linux:       "17d259d1fd4fd37e66794eec25d4b76efc47030214a277aeeb1880790349761a"
    sha256 cellar: :any,                 x86_64_linux:      "c87a794579640bb4035e007b76b74dff2b6f23e9567030e269d1120faf559d39"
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
