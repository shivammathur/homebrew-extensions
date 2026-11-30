# typed: true
# frozen_string_literal: true

require File.expand_path("../Abstract/abstract-php-extension", __dir__)

# Class for GRPC Extension
class GrpcAT70 < AbstractPhpExtension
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
    manifest_sha256 "02a84098e3c3bac9e6cd8fb5ad1ea469877377ade599cda4d3c0d1b891e1edb2"
    sha256 cellar: :any_skip_relocation, arm64_golden_gate: "642a2c76c51665b009839f27efc349232248ae4754ae3a61ea72e88cf6ab6dfe"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:       "af910f6069a35791b0e0ed8c6febf00a0e896c4f0ef978d0695c48f152ad0ec4"
    sha256 cellar: :any_skip_relocation, arm64_sequoia:     "4522b357e50f086309fef75674a54e312c614533878dd723d84c82d0a3e18f4a"
    sha256 cellar: :any,                 arm64_linux:       "b0bf24fdd5a4df2182ec22e8e903cfae02e95458052f3b53d373dc22c3fd5347"
    sha256 cellar: :any,                 x86_64_linux:      "6265865d91b550f530c2fba1733a5869696fa743f2b2812947774ede0fac56f5"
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
