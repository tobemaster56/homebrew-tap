class AntigravityZh < Formula
  desc "Launch Antigravity App with its built-in Simplified Chinese interface"
  homepage "https://github.com/tobemaster56/antigravity-zh"
  version "0.1.0"
  license "MIT"

  on_arm do
    url "https://github.com/tobemaster56/antigravity-zh/releases/download/v#{version}/antigravity-zh-macos-arm64",
        using: :nounzip
    sha256 "8357b92ae45329edf00b07fa66a7f35f5e39e128e92cc954cdd47cd219738dfd"
  end

  on_intel do
    url "https://github.com/tobemaster56/antigravity-zh/releases/download/v#{version}/antigravity-zh-macos-x64",
        using: :nounzip
    sha256 "59a17f2065034d7c6c539f99270f5dae668fe934b4481a8cd662cb53e45499ed"
  end

  depends_on :macos

  def install
    bin.install Dir["antigravity-zh-macos-*"].first => "antigravity-zh"
  end

  def caveats
    <<~EOS
      Save your work and quit /Applications/Antigravity.app before running antigravity-zh.
      Local processes can access the debug port until Antigravity quits.
    EOS
  end

  test do
    assert_match "antigravity-zh", shell_output("#{bin}/antigravity-zh --help")
  end
end
