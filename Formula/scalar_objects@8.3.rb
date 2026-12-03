# typed: true
# frozen_string_literal: true

require File.expand_path("../Abstract/abstract-php-extension", __dir__)

# Class for ScalarObjects Extension
class ScalarObjectsAT83 < AbstractPhpExtension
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
    manifest_sha256 "f887e779616197f48a59b5ab9de9a2bc58ace768a6773a6e14b39b1e6f7b3b86"
    sha256 cellar: :any_skip_relocation, arm64_golden_gate: "8d0a94fbaf780c32f02d789c3f7ca1d8ea7ac3a75abd3b117162f76bd21c6b26"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:       "887356d66de55ecdeb6a05b171ba4ded84592ef23d1fd48e82ed8cfd3a45fc0c"
    sha256 cellar: :any_skip_relocation, arm64_sequoia:     "47f5b43aeac284f0ed76875dc25e6b48527f0925d7e454c58f4a3f63e57a4fda"
    sha256 cellar: :any,                 arm64_linux:       "d733138eec031a362a44827fbc223d5d136957184c7e8e3a3b48f6b5b8815a61"
    sha256 cellar: :any,                 x86_64_linux:      "ed86925c9e58f35dfbfb4a76a246d4559a401e339011d87b5951bc0743f3d8c3"
  end

  def install
    safe_phpize
    system "./configure", "--prefix=#{prefix}", phpconfig
    system "make"
    prefix.install "modules/#{extension}.so"
    write_config_file
  end
end
