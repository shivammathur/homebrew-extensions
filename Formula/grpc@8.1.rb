# typed: true
# frozen_string_literal: true

require File.expand_path("../Abstract/abstract-php-extension", __dir__)

# Class for GRPC Extension
class GrpcAT81 < AbstractPhpExtension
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
    manifest_sha256 "30eab574e6ec0451091498425aa84c1c195846a175b1e58a093e915ca46f0d84"
    sha256 cellar: :any_skip_relocation, arm64_golden_gate: "6547b7e0073a739e709311c9cbf450c7ecbb6c658665610d0533d43fc436b677"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:       "ed8e6466eb11331d8907587a66f2b0aa69c46bb448925f56cdadf0272022491e"
    sha256 cellar: :any_skip_relocation, arm64_sequoia:     "2a654f325246262ffcc5c759fe3370fd9dcf790951c92ebbcedfc3a748596247"
    sha256 cellar: :any,                 arm64_linux:       "9fb9afaa4d802d1a9131a579e0d0e8585d6b648f8cb7d20132dcc2d585758ba5"
    sha256 cellar: :any,                 x86_64_linux:      "c17f770b8dd4cc25b7580890db6acec60465a5c2e20b96d11cf9d4177b98b5d8"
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
