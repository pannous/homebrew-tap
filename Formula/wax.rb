# `brew install pannous/tap/wax`: a release of wax as packed for each system.
# Written by packaging/homebrew/formula.sh of https://github.com/pannous/wax
class Wax < Formula
  desc "One notation for data, programs and proofs, compiled to WebAssembly"
  homepage "https://wax.pannous.com/"
  version "0.1.0"
  license "AGPL-3.0-or-later"

  RELEASE = "https://github.com/pannous/wax/releases/download/v0.1.0/wax-v#{version}".freeze

  on_macos do
    on_arm do
      url "#{RELEASE}-aarch64-apple-darwin.tar.xz"
      sha256 "0dde6f450986bd3a564fe7030782f38f8a82816e9aa65ecc03aeb1ffa0ffe6f7"
    end
    on_intel do
      url "#{RELEASE}-x86_64-apple-darwin.tar.xz"
      sha256 "46c2f38bbbf994f9687404c36480b20fb0b21b5de09e2f40f6dace65c3dcbdf9"
    end
  end

  on_linux do
    on_arm do
      url "#{RELEASE}-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "9567b5ec5a06d71a5c1e24b8abdc715f0b301d9ce9698a4bfc98c192afaa4591"
    end
    on_intel do
      url "#{RELEASE}-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "abad31a15a49639b0acc4d73d5fdcf1a00a1daab589e4025e5a00ccf810ac228"
    end
  end

  def install
    # the native wax finds its compiler, library and tools beside its real path
    libexec.install Dir["*"]
    bin.install_symlink libexec/"wax"
  end

  test do
    (testpath/"hello.wax").write <<~WAX
      names = ["Ada", "Alan"]
      for name in names { print "Hello ${name}" }
    WAX
    assert_equal "Hello Ada\nHello Alan\n", shell_output("#{bin}/wax hello.wax")
  end
end
