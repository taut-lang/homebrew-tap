class Taut < Formula
  desc "Zero-GC systems, GPU, and AI programming language with progressive formal verification"
  homepage "https://taut-lang.github.io/"
  version "0.5.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/taut-lang/taut/releases/download/v0.5.0/taut-v0.5.0-aarch64-apple-darwin.tar.gz"
      sha256 "2d1126b378b4263ea8874666cc8f79bf156f5c8dd869f51feb7fb81f9a6de76a"
    else
      url "https://github.com/taut-lang/taut/releases/download/v0.5.0/taut-v0.5.0-x86_64-apple-darwin.tar.gz"
      sha256 "06e9a8bc7aa33f158ff2b07d33920fa68ed5684ea86035535889d499947d62c8"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/taut-lang/taut/releases/download/v0.5.0/taut-v0.5.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "b1cf856ce2253530c64f2694950499f4b77c7ca36c31b73692ec20cd1aa842b5"
    else
      url "https://github.com/taut-lang/taut/releases/download/v0.5.0/taut-v0.5.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "784a95da935061b96f380c5e54a3ff09d6a2ab7839c3cd63ca0ac56e28d9c394"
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
    assert_match "0.5.0", shell_output("#{bin}/taut --version")
    (testpath/"percent.taut").write <<~TN
      pub type Percent = Int where 0 <= self && self <= 100
      pub pure fn remaining(used Percent) Percent { 100 - used }
      pub fn main() Int { remaining(42) }
    TN
    system bin/"taut", "check", testpath/"percent.taut"
  end
end
