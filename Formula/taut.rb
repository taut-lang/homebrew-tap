class Taut < Formula
  desc "Zero-GC systems, GPU, and AI programming language with progressive formal verification"
  homepage "https://taut-lang.github.io/"
  version "0.6.1"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/taut-lang/taut/releases/download/v0.6.1/taut-v0.6.1-aarch64-apple-darwin.tar.gz"
      sha256 "edff6f076d1c599caabd952c427a9cf2626d6031e985227d519ea8a0be04324f"
    else
      url "https://github.com/taut-lang/taut/releases/download/v0.6.1/taut-v0.6.1-x86_64-apple-darwin.tar.gz"
      sha256 "47c2d37f9a233b723d774b9f647993e2c84c3c2efb6f12ff4da3a785b58ba3e3"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/taut-lang/taut/releases/download/v0.6.1/taut-v0.6.1-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "a39d3f162a4ac3796c466709a1ff20e933efcd7790d9af821ed3b6f11430fb61"
    else
      url "https://github.com/taut-lang/taut/releases/download/v0.6.1/taut-v0.6.1-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "206a6d13db41a91a7059a49a78eee955588b889f6c62d768b49975c3d8ab6c24"
    end
  end

  depends_on "z3" => :recommended

  def install
    bin.install "bin/taut", "bin/taut-llm", "bin/taut-dist"
    (share/"taut").install "share/taut/std"
  end

  def caveats
    <<~EOS
      Taut's standard library is installed at:
        #{HOMEBREW_PREFIX}/share/taut/std
      and is discovered automatically by `taut`.
      For LLVM AOT builds (`taut build`), install llvm: `brew install llvm`.
    EOS
  end

  test do
    assert_match "0.6.1", shell_output("#{bin}/taut --version")
    (testpath/"percent.taut").write <<~TN
      pub type Percent = Int where 0 <= self && self <= 100
      pub pure fn remaining(used Percent) Percent { 100 - used }
      pub fn main() Int { remaining(42) }
    TN
    system bin/"taut", "check", testpath/"percent.taut"
  end
end
