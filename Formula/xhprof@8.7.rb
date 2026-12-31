# typed: true
# frozen_string_literal: true

require File.expand_path("../Abstract/abstract-php-extension", __dir__)

class XhprofAT87 < AbstractPhpExtension
  init
  desc "Hierarchical Profiler for PHP"
  homepage "https://github.com/longxinH/xhprof"
  url "https://pecl.php.net/get/xhprof-2.3.10.tgz"
  sha256 "251aee99c2726ebc6126e1ff0bb2db6e2d5fd22056aa335e84db9f1055d59d95"
  revision 3
  head "https://github.com/longxinH/xhprof.git", branch: "master"
  license "Apache-2.0"

  livecheck do
    url "https://pecl.php.net/rest/r/xhprof/allreleases.xml"
    regex(/<v>(\d+\.\d+\.\d+(?:\.\d+)?)(?=<)/i)
  end

  bottle do
    root_url "https://ghcr.io/v2/shivammathur/extensions"
    manifest_sha256 "45be9318d0d414ac21fe3f05f17bdad8ea6dfbe3f4dc0ec5cbc4360c326b6d94"
    sha256 cellar: :any_skip_relocation, arm64_golden_gate: "c8740d70aa53d2d37b2bd3c951bd2ae1ecb78561c0d12c3c1bdbd5d55c04cfc5"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:       "1dc304de54855b0d1ad66389d3455b6d5319637c525530c9a0df5ffed4c771c4"
    sha256 cellar: :any_skip_relocation, arm64_sequoia:     "ac55b24184e1f47fab6b4619334b06c790269df57299931ce9a9f522b420fb46"
    sha256 cellar: :any,                 arm64_linux:       "73846d85a6b99c324354e92dad452fab63d6e7f51f2209deb944ae410a39cce6"
    sha256 cellar: :any,                 x86_64_linux:      "470e6487fba44be0385ec2e04a8fa500e09e63a950524672dd236ddf3ff2f45c"
  end

  def install
    Dir.chdir "xhprof-#{version}/extension"
    safe_phpize
    system "./configure", "--prefix=#{prefix}", phpconfig, "--enable-xhprof"
    system "make"
    prefix.install "modules/#{extension}.so"
    write_config_file
  end
end
