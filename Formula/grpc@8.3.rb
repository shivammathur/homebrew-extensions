# typed: true
# frozen_string_literal: true

require File.expand_path("../Abstract/abstract-php-extension", __dir__)

# Class for GRPC Extension
class GrpcAT83 < AbstractPhpExtension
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
    manifest_sha256 "0b9b798184b88265b4e22e6dbe2164500382139b6811d02a6bb15342bf85c324"
    sha256 cellar: :any_skip_relocation, arm64_golden_gate: "0881ccc212438309b1d5fea7a1e16a9dd0fe2758f7a020e0738c8122c1a1f18a"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:       "390c632ad8d5392125a8b535cc489a8dc53863b00e7d6c1c60b148dc06802597"
    sha256 cellar: :any_skip_relocation, arm64_sequoia:     "36ee5d15b04d16235d6a74d4f93f9a1e7dbc12aae1ca2abd58f6dcfa85f907c0"
    sha256 cellar: :any,                 arm64_linux:       "98da316a714fde4edef2edcef99cbadf613b205d80fb503544859ebc27661c5c"
    sha256 cellar: :any,                 x86_64_linux:      "792ebc3006749ee3b0e8909bebcd36cfa9c823744a08ff0d3258ca2d6179b150"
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
