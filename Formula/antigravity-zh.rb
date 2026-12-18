class AntigravityZh < Formula
  desc "Launch Antigravity App with its built-in Simplified Chinese interface"
  homepage "https://github.com/tobemaster56/antigravity-zh"
  version "0.1.2"
  license "MIT"

  on_arm do
    url "https://github.com/tobemaster56/antigravity-zh/releases/download/v#{version}/antigravity-zh-macos-arm64",
        using: :nounzip
    sha256 "677c3997a2c338fccde147410663ea203a511eb9ef11c9c9b7c85c8d2328d688"
  end

  on_intel do
    url "https://github.com/tobemaster56/antigravity-zh/releases/download/v#{version}/antigravity-zh-macos-x64",
        using: :nounzip
    sha256 "ba766f49813e05982e920889377be6aa5f2b1448d3234c0617e16cbac83fed00"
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
    assert_match "--debug", shell_output("#{bin}/antigravity-zh --help")
  end
end
