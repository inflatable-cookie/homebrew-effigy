class Effigy < Formula
  desc "Unified task runner for monorepos and nested workspaces"
  homepage "https://github.com/inflatable-cookie/effigy"
  license "MIT"
  version "0.18.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/inflatable-cookie/effigy/releases/download/v0.18.0/effigy-aarch64-apple-darwin"
      sha256 "e54d78897cd0b7c85de925b433d9076e2a9c0818d91318b33540d92171261e7f"
    elsif Hardware::CPU.intel?
      url "https://github.com/inflatable-cookie/effigy/releases/download/v0.18.0/effigy-x86_64-apple-darwin"
      sha256 "8b6aa433b5facdc7e5db11d54593681f86b3d935310a878e04a3c22f8b10832c"
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/inflatable-cookie/effigy/releases/download/v0.18.0/effigy-x86_64-unknown-linux-gnu"
      sha256 "610362d2b53e57c6cbd242226ea767550ac2343a327844abbc4ba83e855f4f13"
    elsif Hardware::CPU.arm?
      url "https://github.com/inflatable-cookie/effigy/releases/download/v0.18.0/effigy-aarch64-unknown-linux-gnu"
      sha256 "947d6fa3d4f4d355bf7d9c39ea3a556c40d1dafa8c18f9af667091056a49b794"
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
