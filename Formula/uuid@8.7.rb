# typed: true
# frozen_string_literal: true

require File.expand_path("../Abstract/abstract-php-extension", __dir__)

# Class for Uuid Extension
class UuidAT87 < AbstractPhpExtension
  init
  desc "Uuid PHP extension"
  homepage "https://github.com/php/pecl-networking-uuid"
  url "https://pecl.php.net/get/uuid-1.3.0.tgz"
  sha256 "b7af055e2c409622f8c5e6242d1c526c00e011a93c39b10ca28040b908da3f37"
  revision 3
  head "https://github.com/php/pecl-networking-uuid.git", branch: "master"
  license "LGPL-2.1-only"

  livecheck do
    url "https://pecl.php.net/rest/r/uuid/allreleases.xml"
    regex(/<v>(\d+\.\d+\.\d+(?:\.\d+)?)(?=<)/i)
  end

  bottle do
    root_url "https://ghcr.io/v2/shivammathur/extensions"
    manifest_sha256 "b9ac1f9ddb92f073dc5ab9274ad41dcb1aeb2590f561d7b3622d32567249b753"
    sha256 cellar: :any, arm64_golden_gate: "a6eb719555915360740a62ef17e7a9c3451e27e7ef1670405c1b61699d4372ff"
    sha256 cellar: :any, arm64_tahoe:       "f80779a94436ea58b277f014e55c1baf72eeb1590dcaca07d6d9a3462222969c"
    sha256 cellar: :any, arm64_sequoia:     "c06d9fcb8e5976ee6507ee7c8e7b467dc3e0d311b7a28b7ab328aa7cc01c5e33"
    sha256 cellar: :any, arm64_linux:       "74561456e3647ef7e4c456485b81edd154cbfd50324fd49dfd963141f2f47ec0"
    sha256 cellar: :any, x86_64_linux:      "56f147b39fa5f7affac85e5ca98cab0ebfbbbe10055279907fdc34f2d8d52ca7"
  end

  depends_on "libuuid"

  def install
    args = %W[
      --with-uuid=#{Utils::Path.formula_opt_prefix("libuuid")}
    ]
    Dir.chdir "uuid-#{version}"
    safe_phpize
    system "./configure", "--prefix=#{prefix}", phpconfig, *args
    system "make"
    prefix.install "modules/#{extension}.so"
    write_config_file
    add_include_files
  end
end
