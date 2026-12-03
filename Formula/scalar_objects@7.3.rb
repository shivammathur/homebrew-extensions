# typed: true
# frozen_string_literal: true

require File.expand_path("../Abstract/abstract-php-extension", __dir__)

# Class for ScalarObjects Extension
class ScalarObjectsAT73 < AbstractPhpExtension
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
    manifest_sha256 "336927ca6bc57360ad96de7cdef4490137168fe91c1cc89bdf4d75dd23057eb2"
    sha256 cellar: :any_skip_relocation, arm64_golden_gate: "6609f546b0206b91c87c80ca6dd70ac2a37530763388ec6bfba888cc6b9ef0a6"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:       "bcdc10bd5c353effe5fba7659cd9df87ca651304d0e0e729cbc82cc30e14574f"
    sha256 cellar: :any_skip_relocation, arm64_sequoia:     "5f88af9b60e02bca9a06bc32abf88d2bd21ac82d3187dbc3fb96d3ef9da4d055"
    sha256 cellar: :any,                 arm64_linux:       "669ba385e0338a0ccc96f903104bf404f5bfcbbf9ec4022f1c2383d54a4b9e81"
    sha256 cellar: :any,                 x86_64_linux:      "8a52b7fca85f85cde4d30669cb9aa52520f106d96705d10b4fd499320c7bc40e"
  end

  def install
    safe_phpize
    system "./configure", "--prefix=#{prefix}", phpconfig
    system "make"
    prefix.install "modules/#{extension}.so"
    write_config_file
  end
end
