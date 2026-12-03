class Taut < Formula
  desc "Zero-GC systems, GPU, and AI programming language with progressive formal verification"
  homepage "https://taut-lang.github.io/"
  version "0.1.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/taut-lang/taut/releases/download/v0.1.0/taut-v0.1.0-aarch64-apple-darwin.tar.gz"
      sha256 "ea709941dd8cdb4833bac040ac98e8be5391930b2707107043c570e78169839f"
    else
      url "https://github.com/taut-lang/taut/releases/download/v0.1.0/taut-v0.1.0-x86_64-apple-darwin.tar.gz"
      sha256 "9778cf16dc1af13cf1fbc2a1ec76264f0cf9dacc5199493a7cfd8789e4c3434c"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/taut-lang/taut/releases/download/v0.1.0/taut-v0.1.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "ac306711ef911addfa1b6a2bea63909912895b1261b7ce8907d0c9b8db3b381a"
    else
      url "https://github.com/taut-lang/taut/releases/download/v0.1.0/taut-v0.1.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "b313f1df5d54dcd1f10cd614b5454b2090a1f0e3962e4a3cd259909aac4993e3"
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
    assert_match "0.1.0", shell_output("#{bin}/taut --version")
    (testpath/"percent.taut").write <<~TN
      pub type Percent = Int where 0 <= self && self <= 100
      pub pure fn remaining(used Percent) Percent { 100 - used }
      pub fn main() Int { remaining(42) }
    TN
    system bin/"taut", "check", testpath/"percent.taut"
  end
end
