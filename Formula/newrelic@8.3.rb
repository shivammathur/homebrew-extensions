# typed: false
# frozen_string_literal: true

require File.expand_path("../Abstract/abstract-php-extension", __dir__)

# Class for Newrelic Extension
class NewrelicAT83 < AbstractPhpExtension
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
    manifest_sha256 "4508fc6054c8ca56befe66680c12148d677c2f777a9fbe3c38eef7fc7fd51e01"
    sha256 cellar: :any, arm64_golden_gate: "668744e754a755d2021449caa30ad35741abc5637a48e3559c2eb753c750f2c7"
    sha256 cellar: :any, arm64_tahoe:       "0b573a9b76994bd43645c08d8ef3bce4a2c07b6cdc3fec0bbeb42c12d88f86d1"
    sha256 cellar: :any, arm64_sequoia:     "130cc3d4873ea4bc2d4328121dae331551e9261864807d2d9d25f873ee2e60bf"
    sha256 cellar: :any, arm64_linux:       "96edd458e2a5d97800c292909a79f5540fa196b0b7569885e3ff0daf59568a59"
    sha256 cellar: :any, x86_64_linux:      "cf88fe0bc1d1c2b559878645b29c86fad79ddbed147f038917aec88d4ae114eb"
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
      newrelic.daemon.address="/tmp/.newrelic83.sock"
      newrelic.daemon.port="/tmp/.newrelic83.sock"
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
