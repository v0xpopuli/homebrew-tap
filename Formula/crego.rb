class Crego < Formula
  desc "TUI-first Go project generator inspired by Spring Initializr and Powerlevel10k"
  homepage "https://github.com/v0xpopuli/crego"
  version "0.1.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/v0xpopuli/crego/releases/download/v0.1.0/crego_0.1.0_darwin_arm64.tar.gz"
      sha256 "c3019d35bdc63b01ae7041b15a51ac03de3124bf14fa4c5706367120f0bdb24f"
    end

    if Hardware::CPU.intel?
      url "https://github.com/v0xpopuli/crego/releases/download/v0.1.0/crego_0.1.0_darwin_amd64.tar.gz"
      sha256 "e2887d07bd4ee0acdb710bc735314fe2d5f852559c18589be13ceb3df4589644"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/v0xpopuli/crego/releases/download/v0.1.0/crego_0.1.0_linux_arm64.tar.gz"
      sha256 "b190d958451eacbb7385e31dc6336f9f197b1ce34998065ec1cb58f9c5243bd3"
    end

    if Hardware::CPU.intel?
      url "https://github.com/v0xpopuli/crego/releases/download/v0.1.0/crego_0.1.0_linux_amd64.tar.gz"
      sha256 "4bb404444ca0ffc13d5e897e6413f81e52da1a18f9f697935acd4dd926e56f61"
    end
  end

  def install
    bin.install "crego"
  end

  test do
    assert_match "crego", shell_output("#{bin}/crego --help")
    assert_match version.to_s, shell_output("#{bin}/crego version")
  end
end
