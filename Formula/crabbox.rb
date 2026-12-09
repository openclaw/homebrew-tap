# typed: false
# frozen_string_literal: true

class Crabbox < Formula
  desc "Remote software testing and execution"
  homepage "https://github.com/openclaw/crabbox"
  license "MIT"

  on_macos do
    if Hardware::CPU.intel?
      url "https://github.com/openclaw/crabbox/releases/download/v0.85.0/crabbox_0.85.0_darwin_amd64.tar.gz"
      sha256 "4faa840bd009ce378983ce9ec246660b4205372cfcb84f833e7bc20e58b995e5"
    end
    if Hardware::CPU.arm?
      url "https://github.com/openclaw/crabbox/releases/download/v0.85.0/crabbox_0.85.0_darwin_arm64.tar.gz"
      sha256 "feb322295733c322ef59bd2e161d5f2aa7086dd23954fa5faf445719da31341a"
    end
  end

  on_linux do
    if Hardware::CPU.intel? && Hardware::CPU.is_64_bit?
      url "https://github.com/openclaw/crabbox/releases/download/v0.85.0/crabbox_0.85.0_linux_amd64.tar.gz"
      sha256 "14cfa0598740b19eb085f9c6c72afa9dd617d3ef6974fcfa5d21a222ed4206e8"
    end
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/openclaw/crabbox/releases/download/v0.85.0/crabbox_0.85.0_linux_arm64.tar.gz"
      sha256 "46bc2857040aceed516ec230a264c543b44f73551e72a082bcb3c092bd306e77"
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
