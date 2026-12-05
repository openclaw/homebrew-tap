class Axorc < Formula
  desc "Inspect and automate macOS Accessibility from the shell"
  homepage "https://github.com/openclaw/AXorcist"
  url on_arch_conditional(
    arm:   "https://github.com/openclaw/AXorcist/releases/download/v0.2.4/axorc-0.2.4-macos-arm64.zip",
    intel: "https://github.com/openclaw/AXorcist/releases/download/v0.2.4/axorc-0.2.4-macos-x86_64.zip",
  )
  sha256 on_arch_conditional(
    arm:   "2bcec26f461fd1dca652cbeaee8c6884bb16aedc43c8d22e78bea4c07248b1ae",
    intel: "41e37584f358f314ce9821c73a70eab0b066ac1893d0a70069ce92f0cb166961",
  )
  license "MIT"

  depends_on macos: :sonoma

  skip_clean "bin/axorc"

  def install
    bin.install "axorc"
  end

  def caveats
    <<~EOS
      axorc requires Accessibility permission:
        System Settings > Privacy & Security > Accessibility
    EOS
  end

  test do
    assert_match "axorc #{version}", shell_output("#{bin}/axorc --version")
    assert_match "USAGE:", shell_output("#{bin}/axorc --help")
    assert_equal [Hardware::CPU.arm? ? "arm64" : "x86_64"],
                 shell_output("/usr/bin/lipo -archs #{bin}/axorc").split.sort
    system "/usr/bin/codesign", "--verify", "--strict", bin/"axorc"
    assert_match "anchor apple generic", shell_output("/usr/bin/codesign -d -r- #{bin}/axorc 2>&1")
  end
end
