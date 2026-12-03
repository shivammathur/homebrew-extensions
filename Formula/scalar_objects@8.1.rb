# typed: true
# frozen_string_literal: true

require File.expand_path("../Abstract/abstract-php-extension", __dir__)

# Class for ScalarObjects Extension
class ScalarObjectsAT81 < AbstractPhpExtension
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
    manifest_sha256 "ee2342cfceebb503539c028b903f04592adf484361d458c0ee97e8471985a63e"
    sha256 cellar: :any_skip_relocation, arm64_golden_gate: "e2df9e8922eb3d838bcbe5cc202c8110454b021406b2a77d6ef6bca9d913329f"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:       "9f1a541d9bdab42ad9712dfbf934f0835cb63702d9237fe7a11631bcdccb8acb"
    sha256 cellar: :any_skip_relocation, arm64_sequoia:     "511f8ceb787afefeaf7de6b5eac2d3279d531c2ba3ff864ac73c2ea51dfe00d0"
    sha256 cellar: :any,                 arm64_linux:       "c277dfdef1121a5e34d9d439a4201b49ab02518799886b07fd8f4a379051c18e"
    sha256 cellar: :any,                 x86_64_linux:      "d38a63d4ac915d4d50a8dbf10a3c79c8c5ca7170021bb03d6537512df060dc22"
  end

  def install
    safe_phpize
    system "./configure", "--prefix=#{prefix}", phpconfig
    system "make"
    prefix.install "modules/#{extension}.so"
    write_config_file
  end
end
