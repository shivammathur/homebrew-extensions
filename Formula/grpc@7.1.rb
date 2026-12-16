# typed: true
# frozen_string_literal: true

require File.expand_path("../Abstract/abstract-php-extension", __dir__)

# Class for GRPC Extension
class GrpcAT71 < AbstractPhpExtension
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
    manifest_sha256 "657371e5f94a2c32ed40a0f9042a4627676ce4e11386d0fa1ff232c4f5fa23b2"
    sha256 cellar: :any_skip_relocation, arm64_golden_gate: "59ae84a3f5b71c1b2be098089cb095578f87f7eb1c1a85b7c8ca2939bf99d702"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:       "5cab8c843513bcac3eded88810dff75767587a62cca874dd92b8420f935f03e8"
    sha256 cellar: :any_skip_relocation, arm64_sequoia:     "2bcbfd3a2c87d6846160731a8b7d668db2b794a2b67e26d1847880f58850ca0f"
    sha256 cellar: :any,                 arm64_linux:       "d5dfa4c56bba028e1cb66753781a71b661b71e7b06d9822c066282d629f94cd5"
    sha256 cellar: :any,                 x86_64_linux:      "73a371fa468922894bd46254248d42218aa3a35132c6417932852613136d8cef"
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
