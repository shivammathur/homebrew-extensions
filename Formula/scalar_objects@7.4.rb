# typed: true
# frozen_string_literal: true

require File.expand_path("../Abstract/abstract-php-extension", __dir__)

# Class for ScalarObjects Extension
class ScalarObjectsAT74 < AbstractPhpExtension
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
    manifest_sha256 "93ed8dc725e5a234724d18e49e2160535f0935a1689013a0046cc7f49a3006c9"
    sha256 cellar: :any_skip_relocation, arm64_golden_gate: "fb9f22144394081f2c59b827116727fb4bc663cfcd4c75ad332a2a1d5750e015"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:       "cffae68a94c049f1c19443dffc114f8dade5284fe1a2cb9a7345b50e024efb4a"
    sha256 cellar: :any_skip_relocation, arm64_sequoia:     "ea835a61a0ac8b151464b91087cd0f419b6523694a1192ce4465954857ca167e"
    sha256 cellar: :any,                 arm64_linux:       "9ba747781745ea807003b6cbc85bfdd15f9441203fbf877e7bbe8c09a1d10887"
    sha256 cellar: :any,                 x86_64_linux:      "6ef3a115ba57f0c3ed07ed6ea5bf07e5a0d4497281e512dbb360f8f17ecded9f"
  end

  def install
    safe_phpize
    system "./configure", "--prefix=#{prefix}", phpconfig
    system "make"
    prefix.install "modules/#{extension}.so"
    write_config_file
  end
end
