# typed: true
# frozen_string_literal: true

require File.expand_path("../Abstract/abstract-php-extension", __dir__)

# Class for GRPC Extension
class GrpcAT84 < AbstractPhpExtension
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
    manifest_sha256 "c892aef0a11e17ecb72df67b477efc361b651e568d2da2ee0f167d33d143e612"
    sha256 cellar: :any_skip_relocation, arm64_golden_gate: "509f8e0670897ebdb3757ed0295793f644d5a1429b165d622d35f2812eda0e77"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:       "5e1107468de78c51f125982da6477320b7c2a8d31ec35fcd9a9a66a25e61b52c"
    sha256 cellar: :any_skip_relocation, arm64_sequoia:     "c77a8c4a2fa3c957bbad50bbac230e20b93f195082d0b4c5cb4d379acc2c4b2b"
    sha256 cellar: :any,                 arm64_linux:       "72503e2ce5ea5e0fbc06f1a2ab92c5176064bc50475d488881deba3115a99ef7"
    sha256 cellar: :any,                 x86_64_linux:      "9ec8ce25a4965faf543e0857c4082d8611042659e12afd91847696d5109988f3"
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
