# typed: false
# frozen_string_literal: true

class Crabbox < Formula
  desc "Remote software testing and execution"
  homepage "https://github.com/openclaw/crabbox"
  license "MIT"

  on_macos do
    if Hardware::CPU.intel?
      url "https://github.com/openclaw/crabbox/releases/download/v0.85.1/crabbox_0.85.1_darwin_amd64.tar.gz"
      sha256 "4f16dc87ca0118ff4c6acfeb2a1dff91bd838d294af0ab2202f75b55fa99a2fc"
    end
    if Hardware::CPU.arm?
      url "https://github.com/openclaw/crabbox/releases/download/v0.85.1/crabbox_0.85.1_darwin_arm64.tar.gz"
      sha256 "30d82be8a7e1e2266d12dffa3f66e0e9119c5d34fbadd562108c4becc463544f"
    end
  end

  on_linux do
    if Hardware::CPU.intel? && Hardware::CPU.is_64_bit?
      url "https://github.com/openclaw/crabbox/releases/download/v0.85.1/crabbox_0.85.1_linux_amd64.tar.gz"
      sha256 "75f1b07c6813518b70ffbe3d2098a7151dad05b54fffecdfd997a4a30b635ff1"
    end
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/openclaw/crabbox/releases/download/v0.85.1/crabbox_0.85.1_linux_arm64.tar.gz"
      sha256 "88af9a72b48b0ae626fe0b34a339bc3e1438644629efcd0a6c5993fa9f708474"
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
