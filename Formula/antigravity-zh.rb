class AntigravityZh < Formula
  desc "Launch Antigravity App with its built-in Simplified Chinese interface"
  homepage "https://github.com/tobemaster56/antigravity-zh"
  version "0.1.1"
  license "MIT"

  on_arm do
    url "https://github.com/tobemaster56/antigravity-zh/releases/download/v#{version}/antigravity-zh-macos-arm64",
        using: :nounzip
    sha256 "584a291ce82f32f1aebe9028387b03007f788964d547c24a21baec9e1c609f97"
  end

  on_intel do
    url "https://github.com/tobemaster56/antigravity-zh/releases/download/v#{version}/antigravity-zh-macos-x64",
        using: :nounzip
    sha256 "2d4f20bdd9257408299472d82f4481ac42abdbd1172951bec1fc688d2da789ca"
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
