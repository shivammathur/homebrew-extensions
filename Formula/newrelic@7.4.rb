# typed: true
# frozen_string_literal: true

require File.expand_path("../Abstract/abstract-php-extension", __dir__)

# Class for Newrelic Extension
class NewrelicAT74 < AbstractPhpExtension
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
    manifest_sha256 "b34816b3c9879ae96d28dc27603d5088d3ebf8027e9120f9b1a2ffbd2bd09946"
    sha256 cellar: :any, arm64_golden_gate: "c66a31b7893fef26081c2a66cfb762f426dcb72c0ba07591d21e239ceb7366fb"
    sha256 cellar: :any, arm64_tahoe:       "6e9144f183bf76a2327185b6e1afdb8cc9dc578880f1e7e39a142f7a3d6e016e"
    sha256 cellar: :any, arm64_sequoia:     "78c22767e827be8963c20b3d33c9a61d13caf720656ef8d0829ca9872c65189f"
    sha256 cellar: :any, arm64_linux:       "ff5043ff68a643fa1b8fe01f1688f7b9183739b532034f13f242e9ac12b03d0d"
    sha256 cellar: :any, x86_64_linux:      "119b4de466465c8d45a15bdc43d069b941ebd23777d267d29ab4e060a103401c"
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
      newrelic.daemon.address="/tmp/.newrelic80.sock"
      newrelic.daemon.port="/tmp/.newrelic80.sock"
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
