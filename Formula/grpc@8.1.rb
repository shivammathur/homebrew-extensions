# typed: true
# frozen_string_literal: true

require File.expand_path("../Abstract/abstract-php-extension", __dir__)

# Class for GRPC Extension
class GrpcAT81 < AbstractPhpExtension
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
    manifest_sha256 "859cef3ee29337b7ca35f8c5755994800afcb41cd4ae7f6f3ab6e3a7f534ab9d"
    sha256 cellar: :any_skip_relocation, arm64_golden_gate: "451e8f8acfddeb28bf7f0833b37bbcd35ce53aa5616eef2590fc585f3ea8517e"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:       "dc33a85b1c15cbacf048a48c9ddec13676848e3ece9f53a9212ed58a22257c58"
    sha256 cellar: :any_skip_relocation, arm64_sequoia:     "2a4acdc3a98ca944ec65a776d732cf8d9d3ceb170318d58c131edd0ad18a5b4f"
    sha256 cellar: :any,                 arm64_linux:       "3aeeecd70b41897953b2d68e9327ed4ec21d67fd1b790ba9dd0e1365074a0986"
    sha256 cellar: :any,                 x86_64_linux:      "c0a64c04a45c3c4877ee34f8f4e5f4e76a6d25ba01d36d0a9b069f0431015787"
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
