# typed: true
# frozen_string_literal: true

require File.expand_path("../Abstract/abstract-php-extension", __dir__)

# Class for GRPC Extension
class GrpcAT84 < AbstractPhpExtension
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
    manifest_sha256 "5f3da850e426e44376a64e818dc39dd7aa0a3cc6b6e3d89a61ffde1601202748"
    sha256 cellar: :any_skip_relocation, arm64_golden_gate: "0946931a6708aa17021e095ece4da5413fc02eee6e8b709e756ff5ba468bf00e"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:       "bb09ebba0b6ce8f149e8db2ef7b7100e35b8f1fb9a7c1d30c0758dced4512597"
    sha256 cellar: :any_skip_relocation, arm64_sequoia:     "da8d014dfe9d08540387f3f5776d41e8000d2994ed8616c5809f326f99f5abf6"
    sha256 cellar: :any,                 arm64_linux:       "d149b5c67e369466a00cb918546c5954d10cf471a3586c8664ab2cd0df8cd599"
    sha256 cellar: :any,                 x86_64_linux:      "da2048e2b2f8aea7e413f932ea87a9eb1fc2d99bddfdc7bce3f4559cf08b0013"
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
