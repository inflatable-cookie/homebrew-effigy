class Effigy < Formula
  desc "Unified task runner for monorepos and nested workspaces"
  homepage "https://github.com/inflatable-cookie/effigy"
  license "MIT"
  version "0.19.2"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/inflatable-cookie/effigy/releases/download/v0.19.2/effigy-aarch64-apple-darwin"
      sha256 "ffbba566e18a9ec57a988f41419a666ac549a316eb231af2f5f02082c50bf28d"
    elsif Hardware::CPU.intel?
      url "https://github.com/inflatable-cookie/effigy/releases/download/v0.19.2/effigy-x86_64-apple-darwin"
      sha256 "9121905f5e60b7ecd07102b2f5ead8cda510f08cc770e7728fe8f368e1d548cb"
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/inflatable-cookie/effigy/releases/download/v0.19.2/effigy-x86_64-unknown-linux-gnu"
      sha256 "0c61cc9dd5e5d14d82123c91c3cb3d669ec7e56c2ef8232872532c6ff3bc7154"
    elsif Hardware::CPU.arm?
      url "https://github.com/inflatable-cookie/effigy/releases/download/v0.19.2/effigy-aarch64-unknown-linux-gnu"
      sha256 "281154c95ee66665af23679de0aacd102b1dec8510d10c1dd48584db0337af78"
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
