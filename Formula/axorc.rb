class Axorc < Formula
  desc "Inspect and automate macOS Accessibility from the shell"
  homepage "https://github.com/openclaw/AXorcist"
  url on_arch_conditional(
    arm:   "https://github.com/openclaw/AXorcist/releases/download/v0.2.6/axorc-0.2.6-macos-arm64.zip",
    intel: "https://github.com/openclaw/AXorcist/releases/download/v0.2.6/axorc-0.2.6-macos-x86_64.zip",
  )
  sha256 on_arch_conditional(
    arm:   "dbbad41858eb1f4abb089302623d5f72c088c1db0d1400416f106fa764868c17",
    intel: "25e4fcf378ccbecf752e03d6cf2300a4352095d70da5e24bdfe14bc717cfad9f",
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
