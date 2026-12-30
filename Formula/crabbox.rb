# typed: false
# frozen_string_literal: true

class Crabbox < Formula
  desc "Remote software testing and execution"
  homepage "https://github.com/openclaw/crabbox"
  license "MIT"

  on_macos do
    if Hardware::CPU.intel?
      url "https://github.com/openclaw/crabbox/releases/download/v0.86.0/crabbox_0.86.0_darwin_amd64.tar.gz"
      sha256 "e0945b7c7d67a2ce83cd75b98fe87ca05302b1548ae376d0b79e9d4e3c520dab"
    end
    if Hardware::CPU.arm?
      url "https://github.com/openclaw/crabbox/releases/download/v0.86.0/crabbox_0.86.0_darwin_arm64.tar.gz"
      sha256 "1f39e83084f477ea3971e11dd08a0cf9d8148aa7017047d697fbcbed914790bd"
    end
  end

  on_linux do
    if Hardware::CPU.intel? && Hardware::CPU.is_64_bit?
      url "https://github.com/openclaw/crabbox/releases/download/v0.86.0/crabbox_0.86.0_linux_amd64.tar.gz"
      sha256 "8ea203f74e7098a6c873aa069bd2408bb05b0dc3cd5636d33fe785704b362e79"
    end
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/openclaw/crabbox/releases/download/v0.86.0/crabbox_0.86.0_linux_arm64.tar.gz"
      sha256 "702437faaa4caff15c23d6a6f7cfaed6b7261f284b3475e90dd97f6399f59f36"
    end
  end

  def install
    companions = %w[crabbox-jj-source crabbox-jj-source.json crabbox-jj-source.NOTICES.txt attribution.json]
    native_source = companions.any? { |file| File.exist?(file) || File.symlink?(file) }
    if native_source && companions.any? { |file| !File.file?(file) || File.symlink?(file) }
      odie "Incomplete native JJ companion bundle"
    end

    bin.install "crabbox"
    bin.install "crabbox-runtime" if File.directory?("crabbox-runtime")
    bin.install "crabbox-apple-vm-helper" if OS.mac? && Hardware::CPU.arm?
    bin.install companions if native_source
  end

  test do
    system bin/"crabbox", "--version"
  end
end
