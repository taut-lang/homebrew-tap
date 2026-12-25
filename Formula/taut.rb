class Taut < Formula
  desc "Zero-GC systems, GPU, and AI programming language with progressive formal verification"
  homepage "https://taut-lang.github.io/"
  version "0.8.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/taut-lang/taut/releases/download/v0.8.0/taut-v0.8.0-aarch64-apple-darwin.tar.gz"
      sha256 "50aeec9712cb2636a7285db7d16fbff94418ad0a0c9a1f060a6fe2a5abbc09cc"
    else
      url "https://github.com/taut-lang/taut/releases/download/v0.8.0/taut-v0.8.0-x86_64-apple-darwin.tar.gz"
      sha256 "868c11d8544d5447508d0de7ecbeb5d8b7638e9dd2567fa81a4efa2ad677f469"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/taut-lang/taut/releases/download/v0.8.0/taut-v0.8.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "5b999fb35ef88a92de4d36dc69775364ab0c68e14f08ba4737d94bb8f2b4d8ff"
    else
      url "https://github.com/taut-lang/taut/releases/download/v0.8.0/taut-v0.8.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "4deaad4f4ade338a5d77393b6798e339063cd21964bdc97d926d6cc718da051b"
    end
  end

  depends_on "z3" => :recommended

  def install
    bin.install "bin/taut"
    (share/"taut").install "share/taut/std"
    (share/"taut").install "share/taut/api" if File.directory?("share/taut/api")
    (share/"taut").install "share/taut/packages" if File.directory?("share/taut/packages")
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
    assert_match "0.8.0", shell_output("#{bin}/taut --version")
    (testpath/"percent.taut").write <<~TN
      pub alias Percent = Int where 0 <= self && self <= 100
      pub pure fn remaining(used Percent) Percent { 100 - used }
      pub fn main() Int { remaining(42) }
    TN
    system bin/"taut", "check", testpath/"percent.taut"
  end
end
