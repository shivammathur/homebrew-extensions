# typed: true
# frozen_string_literal: true

require File.expand_path("../Abstract/abstract-php-extension", __dir__)

# Class for ScalarObjects Extension
class ScalarObjectsAT82 < AbstractPhpExtension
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
    manifest_sha256 "ed7a1814875f2a97cb2b66ccb833b06380ba6a6259fec0905afe7d2d2ecad1ff"
    sha256 cellar: :any_skip_relocation, arm64_golden_gate: "335309717b029c1ee96cb5e7f0048bbc1b8fe358c66c67755eabcaec7a395079"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:       "5c1f8338d726a27281cf1569973ab54240d558f327775468a170ae1a98c92154"
    sha256 cellar: :any_skip_relocation, arm64_sequoia:     "24368aca4d1ec53dcbda1454ed3c337686263abdc921fda32658fa7417f3a55a"
    sha256 cellar: :any,                 arm64_linux:       "a0d4814eca04dd90f1d6a0cd5b101acc3b31939b11176aa34af3987c3a2cf06b"
    sha256 cellar: :any,                 x86_64_linux:      "10647f94b20075e3e8191f1711be9784847f7c52e2b2065a22cd036a799d779f"
  end

  def install
    safe_phpize
    system "./configure", "--prefix=#{prefix}", phpconfig
    system "make"
    prefix.install "modules/#{extension}.so"
    write_config_file
  end
end
