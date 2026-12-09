# typed: true
# frozen_string_literal: true

require File.expand_path("../Abstract/abstract-php-extension", __dir__)

# Class for Newrelic Extension
class NewrelicAT81 < AbstractPhpExtension
  init
  desc "Newrelic PHP extension"
  homepage "https://github.com/newrelic/newrelic-php-agent"
  url "https://github.com/newrelic/newrelic-php-agent/archive/refs/tags/v12.14.0.44.tar.gz"
  sha256 "884d874b9e01c77658b9c1c6efe1dda66e209c8b6442d4dd86c21387c079fabd"
  head "https://github.com/newrelic/newrelic-php-agent.git", branch: "main"
  license "Apache-2.0"

  livecheck do
    url :stable
    strategy :github_latest
  end

  bottle do
    root_url "https://ghcr.io/v2/shivammathur/extensions"
    manifest_sha256 "8d327ff32ad4dd7856ddd3ac25d019df13414989541da3f3cbbf2358398347ef"
    sha256 cellar: :any, arm64_golden_gate: "45effe718fdbb0ac5b3e0067ba95a7044ba5bfe819ced44c2f059b8ec5e8f3ac"
    sha256 cellar: :any, arm64_tahoe:       "7eb218fd74bfa840819e629bb39598b1aef45fcc61e68c880d8ab748e984b46f"
    sha256 cellar: :any, arm64_sequoia:     "7979169ca7e24e1a2004a6c89603d0e3c42985bb03432056199c5f13792e6b83"
    sha256 cellar: :any, arm64_linux:       "9ca43e65a59c5d8274899aa26d0bdb274400850c6ef6b74f3e3354d4e86d69a2"
    sha256 cellar: :any, x86_64_linux:      "56a44163ea0bd97f2d45cfe19ac1128bf7caf51278488f3434ee20bb8166d84a"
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
