class Taut < Formula
  desc "Zero-GC systems, GPU, and AI programming language with progressive formal verification"
  homepage "https://taut-lang.github.io/"
  version "0.2.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/taut-lang/taut/releases/download/v0.2.0/taut-v0.2.0-aarch64-apple-darwin.tar.gz"
      sha256 "666c21277e576595fbae7f44eab36ebbee6a1c0779c23e395bfae9ab9fd8774d"
    else
      url "https://github.com/taut-lang/taut/releases/download/v0.2.0/taut-v0.2.0-x86_64-apple-darwin.tar.gz"
      sha256 "f88e39cdfdf32d58a68941d3c191d935f3649294433dbde4a07787d35a07f1f6"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/taut-lang/taut/releases/download/v0.2.0/taut-v0.2.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "d73dd7307ea88324ee9f5185c758a0ecd9103355899236cc5af914c6758126c0"
    else
      url "https://github.com/taut-lang/taut/releases/download/v0.2.0/taut-v0.2.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "b431c0ca5feb1cf55c3f16c2ea755d65f623748c565866a7b95ac3c538d6f203"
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
    assert_match "0.2.0", shell_output("#{bin}/taut --version")
    (testpath/"percent.taut").write <<~TN
      pub type Percent = Int where 0 <= self && self <= 100
      pub pure fn remaining(used Percent) Percent { 100 - used }
      pub fn main() Int { remaining(42) }
    TN
    system bin/"taut", "check", testpath/"percent.taut"
  end
end
