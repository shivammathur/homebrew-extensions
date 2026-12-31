# typed: true
# frozen_string_literal: true

require File.expand_path("../Abstract/abstract-php-extension", __dir__)

# Class for Oauth Extension
class OauthAT87 < AbstractPhpExtension
  init
  desc "Oauth PHP extension"
  homepage "https://github.com/php/pecl-web_services-oauth"
  url "https://pecl.php.net/get/oauth-2.0.10.tgz"
  sha256 "1fd5e074dacf5149603493c454b476d69850bec0a71d7ea69a36a00db728a0fb"
  revision 3
  head "https://github.com/php/pecl-web_services-oauth.git", branch: "master"
  license "BSD-3-Clause"

  livecheck do
    url "https://pecl.php.net/rest/r/oauth/allreleases.xml"
    regex(/<v>(\d+\.\d+\.\d+(?:\.\d+)?)(?=<)/i)
  end

  bottle do
    root_url "https://ghcr.io/v2/shivammathur/extensions"
    manifest_sha256 "e4533fd0b91f73f52dc6601064e4ca72656cc98c45a1987ac61615eabceb82a5"
    sha256 cellar: :any_skip_relocation, arm64_golden_gate: "cd18b94d30d44edab7c537d997ac49cf97e1fe879631e5cd194f7dd40a211766"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:       "0e4e0a88c273a3b202b1e3bceb824ecdfb3f17c33b3dc89e808922e5ccadbcac"
    sha256 cellar: :any_skip_relocation, arm64_sequoia:     "b0bc5a07b1036894c3a3ec266a3e88e90d2d7591f3689f2df004c52bf5203855"
    sha256 cellar: :any,                 arm64_linux:       "5fec9c72339718212cbf7beef49ba6c3932dce72e6e9282cda105ea7c04029ea"
    sha256 cellar: :any,                 x86_64_linux:      "79ccc449d9bbb0fc618d2dd87fc14159060adbff69b5592862afa59d8e1b7ced"
  end

  depends_on "curl"

  def install
    Dir.chdir "oauth-#{version}"
    inreplace %w[
      oauth.c
      php_oauth.h
      provider.c
      provider.h
    ], "XtOffsetOf", "offsetof"
    safe_phpize
    system "./configure", "--prefix=#{prefix}", phpconfig, "--enable-oauth"
    system "make"
    prefix.install "modules/#{extension}.so"
    write_config_file
    add_include_files
  end
end
