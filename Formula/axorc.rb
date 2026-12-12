class Axorc < Formula
  desc "Inspect and automate macOS Accessibility from the shell"
  homepage "https://github.com/openclaw/AXorcist"
  url on_arch_conditional(
    arm:   "https://github.com/openclaw/AXorcist/releases/download/v0.2.5/axorc-0.2.5-macos-arm64.zip",
    intel: "https://github.com/openclaw/AXorcist/releases/download/v0.2.5/axorc-0.2.5-macos-x86_64.zip",
  )
  sha256 on_arch_conditional(
    arm:   "3b81c953830582e872e9b57c578e2faefefd07e882f51296396519cc1fd91d84",
    intel: "b4ba5cb9a1ffaf6301e16ea115bc441ec034583a5ee29792f4b09ee8efdf9c3f",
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
