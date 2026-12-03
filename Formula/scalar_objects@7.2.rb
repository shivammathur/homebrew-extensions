# typed: true
# frozen_string_literal: true

require File.expand_path("../Abstract/abstract-php-extension", __dir__)

# Class for ScalarObjects Extension
class ScalarObjectsAT72 < AbstractPhpExtension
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
    manifest_sha256 "722c73e9518ae5aba217d9d3f937ddabd368a62fd750712593232cfaeec201a2"
    sha256 cellar: :any_skip_relocation, arm64_golden_gate: "a01ac5d3584e808e6986ec73b8ceb12bbb1c8f22ddd7d70b443f56d62cf144b1"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:       "3250d722dd3a33bd131f5d3286f3a14374db5163969755f301e775499602a7d1"
    sha256 cellar: :any_skip_relocation, arm64_sequoia:     "460cd422c2213d4efd48afdd5c7d32885756f7f02f0a154ad423435f390be047"
    sha256 cellar: :any,                 arm64_linux:       "3b8aa735be5794c01a58450788272d3873c2809784a19fcd82cbdc4b6bfd8f3f"
    sha256 cellar: :any,                 x86_64_linux:      "9cda6ace7fca8ab328aba1e73e337b40c787ab08c3c4955422702ff7637faa97"
  end

  def install
    safe_phpize
    system "./configure", "--prefix=#{prefix}", phpconfig
    system "make"
    prefix.install "modules/#{extension}.so"
    write_config_file
  end
end
