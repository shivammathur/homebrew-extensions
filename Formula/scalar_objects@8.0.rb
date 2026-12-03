# typed: true
# frozen_string_literal: true

require File.expand_path("../Abstract/abstract-php-extension", __dir__)

# Class for ScalarObjects Extension
class ScalarObjectsAT80 < AbstractPhpExtension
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
    manifest_sha256 "de01e5c596d1ff647fdf855bd0110e1db95397dd24ed20322ba4d289887885b5"
    sha256 cellar: :any_skip_relocation, arm64_golden_gate: "01b9aa1e72e464e4f930fa9baa046a8088423284e67294209e1d2d66c3a28da9"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:       "77b3be2d3ff77c01848531e9a321056b0fe04ebaedecc7af579f6f93945dee70"
    sha256 cellar: :any_skip_relocation, arm64_sequoia:     "1b63eb1e71d41bb31faa65aba93d04501efa0f8ad12a8def2a44062f529e622a"
    sha256 cellar: :any,                 arm64_linux:       "0c8c9991e05fd9e8e1cda1b549acd57e6dda727e955b3ee4de2e259a760067d5"
    sha256 cellar: :any,                 x86_64_linux:      "5f334d8878503198cc97872a3478a68f4fc89cc2819b1691ea099fe51e253dce"
  end

  def install
    safe_phpize
    system "./configure", "--prefix=#{prefix}", phpconfig
    system "make"
    prefix.install "modules/#{extension}.so"
    write_config_file
  end
end
