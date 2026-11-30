# typed: true
# frozen_string_literal: true

require File.expand_path("../Abstract/abstract-php-extension", __dir__)

# Class for GRPC Extension
class GrpcAT71 < AbstractPhpExtension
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
    manifest_sha256 "dc9f7ff89bda21bacf219d68330e213735e5c2a82e36b3c1faaaf9b551c4bbe9"
    sha256 cellar: :any_skip_relocation, arm64_golden_gate: "e9181071d9807f82fe2bbfd9cd65634b98f9ddd6090a01baf2d993d6b09da198"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:       "3e800f2b7834271b0bacdde83cd374c3a33688608c908ae39f1720adc99c8852"
    sha256 cellar: :any_skip_relocation, arm64_sequoia:     "e59e1de5a1cd685e0048708ce97a4f3c19d4491a52ec251bed709c1af2872e0b"
    sha256 cellar: :any,                 arm64_linux:       "1b175bf6fc11f24c212371d0a20b1180d41db2428c61c093bfd5fb000d8a2d7d"
    sha256 cellar: :any,                 x86_64_linux:      "65b84f94ca634015a20ba58f1f693ad1e9dbb1308efd2a68cad21c4863fed772"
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
