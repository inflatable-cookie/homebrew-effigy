class Effigy < Formula
  desc "Unified task runner for monorepos and nested workspaces"
  homepage "https://github.com/inflatable-cookie/effigy"
  license "MIT"
  version "0.19.1"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/inflatable-cookie/effigy/releases/download/v0.19.1/effigy-aarch64-apple-darwin"
      sha256 "88854d158347194d079d1cff02fa9deda189a440d20ea177bc0bcf9e567e19cc"
    elsif Hardware::CPU.intel?
      url "https://github.com/inflatable-cookie/effigy/releases/download/v0.19.1/effigy-x86_64-apple-darwin"
      sha256 "d140b5306e322639f8ac103e1da1f92eefa59a1bfed96c1947c5d585402a64d2"
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/inflatable-cookie/effigy/releases/download/v0.19.1/effigy-x86_64-unknown-linux-gnu"
      sha256 "84b011635e91ab1a80d359cf5e3ff1c679eda25e1813640d04fafa6e93ed2aee"
    elsif Hardware::CPU.arm?
      url "https://github.com/inflatable-cookie/effigy/releases/download/v0.19.1/effigy-aarch64-unknown-linux-gnu"
      sha256 "d38cf4102593d89f1b37ab3928857817ea2721a225067c6a9917ec5974e2ebd2"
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
