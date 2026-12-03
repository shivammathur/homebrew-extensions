# typed: true
# frozen_string_literal: true

require File.expand_path("../Abstract/abstract-php-extension", __dir__)

# Class for ScalarObjects Extension
class ScalarObjectsAT84 < AbstractPhpExtension
  init
  desc "Scalar objects PHP extension"
  homepage "https://github.com/nikic/scalar_objects"
  url "https://github.com/nikic/scalar_objects/archive/302be84dad9f95ea439ab5163e61a31fc190eb88.tar.gz"
  sha256 "f460b0f34d3e487f12b38323fa7a312330ca5a799f9df69c34e7e4bd535f834a"
  version "86dbcc0c939732faac93e3c5ea233205df142bf0"
  head "https://github.com/nikic/scalar_objects.git", branch: "master"
  license "MIT"

  livecheck do
    skip "No tagged releases; using latest commit"
  end

  bottle do
    root_url "https://ghcr.io/v2/shivammathur/extensions"
    rebuild 1
    manifest_sha256 "69d74984dd5b529ac10d9f780fea9d2ea45a653ad0c8344402bbbcb4b3165127"
    sha256 cellar: :any_skip_relocation, arm64_golden_gate: "5c08b41d7d0bb19b8957b7b9e94d4f66108c01abc5269c902cb19241502b301f"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:       "35556b44dc72f926b188725fe799a2ac98ec539b45b46a2e3e25f7355fd11078"
    sha256 cellar: :any_skip_relocation, arm64_sequoia:     "68daa53873d86efbfb98e9ccbd5ca8faf6a6dec6171286fc84fb8b0cd163b45b"
    sha256 cellar: :any,                 arm64_linux:       "b9a385e21588052fba154bf4074c4a57872bdd999ac8c211e5b4acd18f589f68"
    sha256 cellar: :any,                 x86_64_linux:      "d41891b93a7d17b56273dfc25f3e6d5f1b593ca8bd4ecb2bccae57344ac41901"
  end

  def install
    safe_phpize
    system "./configure", "--prefix=#{prefix}", phpconfig
    system "make"
    prefix.install "modules/#{extension}.so"
    write_config_file
  end
end
