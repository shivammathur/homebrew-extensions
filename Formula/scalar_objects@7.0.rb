# typed: true
# frozen_string_literal: true

require File.expand_path("../Abstract/abstract-php-extension", __dir__)

# Class for ScalarObjects Extension
class ScalarObjectsAT70 < AbstractPhpExtension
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
    manifest_sha256 "2f3cd2a23a39e289c113ff6e5f813784ce68a2fd3c1fdee21b40ab370cd3fc2f"
    sha256 cellar: :any_skip_relocation, arm64_golden_gate: "b1fc29740233d7cee9616d7aa7e2a90587634f8cfb59ff25460fa4faced27196"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:       "ad93ab69037dea8213bfee6546024861ba3ad90779002abcd82b4ede4c2746fb"
    sha256 cellar: :any_skip_relocation, arm64_sequoia:     "f392cb35f1ec7a43f0c840a053cd5019928796ef439b803c3cbce54208da9e28"
    sha256 cellar: :any,                 arm64_linux:       "3564be5754d2e0c5a86381e00969e766c6eca53778a21c28f34ed381ceda1778"
    sha256 cellar: :any,                 x86_64_linux:      "d5161f42a5f299869dc0f6b0a2df288aafc247d5aeca0ad6e4129d2fe9c20998"
  end

  def install
    safe_phpize
    system "./configure", "--prefix=#{prefix}", phpconfig
    system "make"
    prefix.install "modules/#{extension}.so"
    write_config_file
  end
end
