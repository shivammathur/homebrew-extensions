# typed: true
# frozen_string_literal: true

require File.expand_path("../Abstract/abstract-php-extension", __dir__)

# Class for Newrelic Extension
class NewrelicAT81 < AbstractPhpExtension
  init
  desc "Newrelic PHP extension"
  homepage "https://github.com/newrelic/newrelic-php-agent"
  url "https://github.com/newrelic/newrelic-php-agent/archive/refs/tags/v12.15.0.45.tar.gz"
  sha256 "f1ff9273fc3fe128d0898cf5789f40abdb43e8faa5e657f88ee4e68e51069318"
  head "https://github.com/newrelic/newrelic-php-agent.git", branch: "main"
  license "Apache-2.0"

  livecheck do
    url :stable
    strategy :github_latest
  end

  bottle do
    root_url "https://ghcr.io/v2/shivammathur/extensions"
    manifest_sha256 "705b8ce6dfacdd6dd2ac539a71a182e34c2e2d71fd8ff155a3df2b384a51e024"
    sha256 cellar: :any, arm64_golden_gate: "1f8ba8257433586a898edf05002809d1061c3f081f1c2d3f84f73d8393a38346"
    sha256 cellar: :any, arm64_tahoe:       "c4f02294b0d8f1c016d0b0b7bffba957e66986d8d360f2efb90494ebb80ec7cb"
    sha256 cellar: :any, arm64_sequoia:     "fb9974da19ba6ee711d5ca1a9b8130010b23fcc612c62de3f32796da00b3083a"
    sha256 cellar: :any, arm64_linux:       "0fc429667eba475bbc9dcd2431d22ec84a65103076c5fe5185d793ecff478e56"
    sha256 cellar: :any, x86_64_linux:      "561f042be8cc526712e6d4bd4fd2aed51db7b9552aa36566e9e36621ff32db31"
  end

  # for pcre_compile
  depends_on "pcre"

  # for the agent
  depends_on "protobuf-c"

  # for aclocal + glibtoolize
  depends_on "automake" => :build
  depends_on "libtool" => :build

  # for the daemon
  depends_on "go" => :build

  def config_file_content
    <<~EOS
      [#{extension}]
      #{extension_type}="#{module_path}"
      newrelic.daemon.location="#{prefix}/daemon"
      newrelic.daemon.address="/tmp/.newrelic81.sock"
      newrelic.daemon.port="/tmp/.newrelic81.sock"
      newrelic.logfile="/var/log/newrelic_php_agent.log"
      newrelic.daemon.logfile="/var/log/newrelic_daemon.log"
    EOS
  rescue error
    raise error
  end

  def install
    inreplace "agent/config.m4", "-l:libprotobuf-c.a", "-lprotobuf-c"
    inreplace "axiom/Makefile", "AXIOM_CFLAGS += -Wimplicit-fallthrough", "#AXIOM_CFLAGS += -Wimplicit-fallthrough"
    inreplace "daemon/go.mod", /toolchain go.*/, "toolchain go#{Formula["go"].version}"
    inreplace "agent/php_txn.h",
              "nr_php_txn_get_supported_security_policy_settings();",
              "nr_php_txn_get_supported_security_policy_settings(nrtxnopt_t* opts);"
    inreplace "agent/php_txn_private.h",
              "nr_php_txn_get_supported_security_policy_settings();",
              "nr_php_txn_get_supported_security_policy_settings(nrtxnopt_t* opts);"
    system "make", "-C", "axiom", "v1.pb-c.c"
    system "make", "all"
    prefix.install "agent/modules/#{extension}.so"
    prefix.install "bin/daemon"
    write_config_file
  end
end
