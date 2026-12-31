# typed: true
# frozen_string_literal: true

require File.expand_path("../Abstract/abstract-php-extension", __dir__)

# Class for Zmq Extension
class ZmqAT87 < AbstractPhpExtension
  init
  desc "Zmq PHP extension"
  homepage "https://github.com/zeromq/php-zmq"
  url "https://github.com/zeromq/php-zmq/archive/616b6c64ffd3866ed038615494306dd464ab53fc.tar.gz"
  sha256 "5cb6e5857623cb173ad89fa600529e71328361906127604297b6c4ffd1349f88"
  version "1.1.3"
  revision 3
  head "https://github.com/zeromq/php-zmq.git", branch: "master"
  license "BSD-3-Clause"

  bottle do
    root_url "https://ghcr.io/v2/shivammathur/extensions"
    manifest_sha256 "fb09f4192bbd84540a920b6eb2aee02940fed5a41611b263c913e90a2dc90ad5"
    sha256 cellar: :any, arm64_golden_gate: "ca38ea6bf99094993758f16443fc71fe20599bdf116fad97f505bbce5e5dea2e"
    sha256 cellar: :any, arm64_tahoe:       "58b51a37c07f29c7230170b2d09b02411ce1f02e843dd0f5dc27658809b9a807"
    sha256 cellar: :any, arm64_sequoia:     "b0623d3f17c915ef5717eb7e45fe6574708d06cd1a2c8dab048227c3b9157b8c"
    sha256 cellar: :any, arm64_linux:       "dc43dc79d70fa70f97f832308643baddb07e14cd8a95e4ea837c7bdb2296bf88"
    sha256 cellar: :any, x86_64_linux:      "0f19f2ff0fb8e69ec99dda6306d8321bee401c66b71db3dc0132bc2ef94904a8"
  end

  depends_on "zeromq"

  on_macos do
    depends_on "czmq"
  end

  def install
    ENV["PKG_CONFIG"] = "#{HOMEBREW_PREFIX}/bin/pkg-config"
    args = %W[
      prefix=#{prefix}
    ]
    on_macos do
      args << "--with-czmq=#{Utils::Path.formula_opt_prefix("czmq")}"
    end
    inreplace "package.xml", "@PACKAGE_VERSION@", version.to_s
    inreplace "php-zmq.spec", "@PACKAGE_VERSION@", version.to_s
    inreplace "php_zmq.h", "@PACKAGE_VERSION@", version.to_s
    inreplace "zmq.c", "zend_exception_get_default()", "zend_ce_exception"
    inreplace %w[php5/zmq.c php5/zmq_pollset.c zmq.c zmq_pollset.c], "zval_dtor", "zval_ptr_dtor_nogc"
    inreplace "zmq_device.c", "zval_is_true", "zend_is_true"
    inreplace %w[zmq.c zmq_object_access.c], "XtOffsetOf", "offsetof"
    patch_spl_symbols
    safe_phpize
    system "./configure", "--prefix=#{prefix}", phpconfig, *args
    system "make"
    prefix.install "modules/#{extension}.so"
    write_config_file
    add_include_files
  end
end
