class Effigy < Formula
  desc "Unified task runner for monorepos and nested workspaces"
  homepage "https://github.com/inflatable-cookie/effigy"
  license "MIT"
  version "0.18.1"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/inflatable-cookie/effigy/releases/download/v0.18.1/effigy-aarch64-apple-darwin"
      sha256 "6fe0c2306b14832cb8055d5dedf67a38514ffc4c64f2af262fd9fcdd739112d7"
    elsif Hardware::CPU.intel?
      url "https://github.com/inflatable-cookie/effigy/releases/download/v0.18.1/effigy-x86_64-apple-darwin"
      sha256 "df1bd7e5836e59103b653c6999a020a6a9591b34bf256171205141b42e59a8b2"
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/inflatable-cookie/effigy/releases/download/v0.18.1/effigy-x86_64-unknown-linux-gnu"
      sha256 "00dcca5f055594fb950f1bb7f9e805b26d2c6d8f455d7fea6513970f6cbbaf1b"
    elsif Hardware::CPU.arm?
      url "https://github.com/inflatable-cookie/effigy/releases/download/v0.18.1/effigy-aarch64-unknown-linux-gnu"
      sha256 "e986a49378c3ca10b48f3704a173c740dd7a8180790bd38b3caf0eced0ce60b5"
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
