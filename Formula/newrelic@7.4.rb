# typed: true
# frozen_string_literal: true

require File.expand_path("../Abstract/abstract-php-extension", __dir__)

# Class for Newrelic Extension
class NewrelicAT74 < AbstractPhpExtension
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
    manifest_sha256 "eb9f72a1e205489892f39278356a55f65f1774b09e25c21e1dd58780d916b101"
    sha256 cellar: :any, arm64_golden_gate: "b42de6ac8f70cf05f3f83a88d64aea39c11cc41702b99ace77968050e45b82e6"
    sha256 cellar: :any, arm64_tahoe:       "0e7c5d0421bd9ab2b86a8b0e2fbb7a48d7292edecf3e8a48b3f46ee55c8dcd5c"
    sha256 cellar: :any, arm64_sequoia:     "90cf977f0534857cb47a410a45130e8a8eac54a53763c6c337d9f8bbeb55322c"
    sha256 cellar: :any, arm64_linux:       "233dd294fccbf147fb7baac4fb0c11828448ba31b056321d27a6862f325e28c3"
    sha256 cellar: :any, x86_64_linux:      "35a8997702a02d6b956f01a5ae4400356df61d195f7f1e39682648139d44e84e"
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
