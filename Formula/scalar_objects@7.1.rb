# typed: true
# frozen_string_literal: true

require File.expand_path("../Abstract/abstract-php-extension", __dir__)

# Class for ScalarObjects Extension
class ScalarObjectsAT71 < AbstractPhpExtension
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
    manifest_sha256 "1f32249cda14d8f0155d643d2e7352cba99f267226fa6dd54e4a09ea6d92743f"
    sha256 cellar: :any_skip_relocation, arm64_golden_gate: "e8724d150f01753bb46472805915783e077c17219462c1b522030b5b739cee15"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:       "d40547192ac8434283a007d84fcacc2ef883d6a3e4f61579c770f26c36790ec2"
    sha256 cellar: :any_skip_relocation, arm64_sequoia:     "de0bf10cb753465c0c53ee359c42ea0991efe6e1b3e98a182504e065feae0105"
    sha256 cellar: :any,                 arm64_linux:       "5742cef118f79189d77ebe26918c2496995d2aa3ac5116189a3f18fba0f7c6a5"
    sha256 cellar: :any,                 x86_64_linux:      "14a77e2a3514682ee014a6324d118c89caa7ed6e6f177ad67040feaa1e9a5315"
  end

  def install
    safe_phpize
    system "./configure", "--prefix=#{prefix}", phpconfig
    system "make"
    prefix.install "modules/#{extension}.so"
    write_config_file
  end
end
