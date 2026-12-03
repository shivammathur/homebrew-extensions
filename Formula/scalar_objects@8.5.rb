# typed: true
# frozen_string_literal: true

require File.expand_path("../Abstract/abstract-php-extension", __dir__)

# Class for ScalarObjects Extension
class ScalarObjectsAT85 < AbstractPhpExtension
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
    manifest_sha256 "70cca8bab3322cef8fbbfeb182d955fc9eb03e28049e162b8b16045ca5161585"
    sha256 cellar: :any_skip_relocation, arm64_golden_gate: "a2aa510f536263e8fc789fc7ff56cf0617c33463cadc60ab7f64b8cc3bbb096d"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:       "ec4fa458c5ce87fb94f7f25c861eaee883ab2ba7cc15840bc310b14df69e856a"
    sha256 cellar: :any_skip_relocation, arm64_sequoia:     "8d1a1c4ccd8610cdae6d96e29306a80334eb736399a29feea0c47285671b64d7"
    sha256 cellar: :any,                 arm64_linux:       "eb946ac6b32f1c2a9667649f72c27666b02b04a8582e901c41edd2b5b1a1702a"
    sha256 cellar: :any,                 x86_64_linux:      "182caa779d4aacf30931dac662e9dc3402f4218f52ee61854adce764b10929c5"
  end

  def install
    safe_phpize
    system "./configure", "--prefix=#{prefix}", phpconfig
    system "make"
    prefix.install "modules/#{extension}.so"
    write_config_file
  end
end
