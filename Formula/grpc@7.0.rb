# typed: true
# frozen_string_literal: true

require File.expand_path("../Abstract/abstract-php-extension", __dir__)

# Class for GRPC Extension
class GrpcAT70 < AbstractPhpExtension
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
    manifest_sha256 "e0a3ac4ee1a0ccd69c0318be3556e0a3769ac13648b79e6171a47842c2b2cf3d"
    sha256 cellar: :any_skip_relocation, arm64_golden_gate: "6eaf2880688bb6f9dd704c40a0ec09b030ceac71ca1ebeba2ea1d46d51d83c00"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:       "a2b52e9eacf2887d4e2049be015003dc5ee9f2ca1206dbe8470db83d1b0bbe2d"
    sha256 cellar: :any_skip_relocation, arm64_sequoia:     "2e033636c39fedda83d50621a2ad57c47abd90b07ba12a1a1057cff9f2c20342"
    sha256 cellar: :any,                 arm64_linux:       "ab641bbfcfed86a53e291e04fff7a1372acad0991cedf0065cb95b42bed292af"
    sha256 cellar: :any,                 x86_64_linux:      "e756a68e64fc7195dd74776daaa72432cb2d5c25c70995f6be8cd29cbc560c98"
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
