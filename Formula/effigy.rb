class Effigy < Formula
  desc "Unified task runner for monorepos and nested workspaces"
  homepage "https://github.com/inflatable-cookie/effigy"
  license "MIT"
  version "0.19.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/inflatable-cookie/effigy/releases/download/v0.19.0/effigy-aarch64-apple-darwin"
      sha256 "fff42872f589ebbc29b7522523157080e056226b318b2ff66ba745a1cd3ea20e"
    elsif Hardware::CPU.intel?
      url "https://github.com/inflatable-cookie/effigy/releases/download/v0.19.0/effigy-x86_64-apple-darwin"
      sha256 "e4c0918a610697b29a9399d37f126a921f9e220d0d2245f572c59628f411f6dc"
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/inflatable-cookie/effigy/releases/download/v0.19.0/effigy-x86_64-unknown-linux-gnu"
      sha256 "a9621e1cb337c07cb8c51413bfbfde1a34ba46140ce98bec0670822d6d6737ff"
    elsif Hardware::CPU.arm?
      url "https://github.com/inflatable-cookie/effigy/releases/download/v0.19.0/effigy-aarch64-unknown-linux-gnu"
      sha256 "7840531fd6e87e7570f89ce411f89b4fd8aed12bf49096416255a623d437ad7b"
    end
  end

  def install
    binary = stable.url.split("/").last
    bin.install binary => "effigy"
  end

  test do
    assert_match "effigy", shell_output("#{bin}/effigy --help")
  end
end
