# typed: true
# frozen_string_literal: true

require File.expand_path("../Abstract/abstract-php-extension", __dir__)

# Class for GRPC Extension
class GrpcAT74 < AbstractPhpExtension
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
    manifest_sha256 "b25db6b4467c894c2e0d0e996d918f4ebe4e4efb4bbd4a7c3b9cc940c1d7a6dd"
    sha256 cellar: :any_skip_relocation, arm64_golden_gate: "e021951e7f94d3c73154463aff50655da6873375ed82448d2bb83007465b2baf"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:       "bbe4932bf129e4644b746c37b01b88a6d985e29efe351fbf15f72da49cfcd23a"
    sha256 cellar: :any_skip_relocation, arm64_sequoia:     "1fc945640c71d745f7f08260abf928ad7e473a4bfea6cb6201cb6d492e7a838d"
    sha256 cellar: :any,                 arm64_linux:       "df3affab82b52bef800f11467f83e78fbc7e898f187a9c37ee88195420d468b4"
    sha256 cellar: :any,                 x86_64_linux:      "dc5738688b831008b47a74b94d35fb8c1e150d534bd9c814ae496d7caaeb483e"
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
