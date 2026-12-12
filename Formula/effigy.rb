class Effigy < Formula
  desc "Unified task runner for monorepos and nested workspaces"
  homepage "https://github.com/inflatable-cookie/effigy"
  license "MIT"
  version "0.18.3"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/inflatable-cookie/effigy/releases/download/v0.18.3/effigy-aarch64-apple-darwin"
      sha256 "7f3ec38fc0e82630be93433b20bd227a5132bb2e0a72625ae1ac53842ea089db"
    elsif Hardware::CPU.intel?
      url "https://github.com/inflatable-cookie/effigy/releases/download/v0.18.3/effigy-x86_64-apple-darwin"
      sha256 "27170aa46465082d1caf741fb6a8b37c0b69d6fbc88f42485c0992f01e12cdb9"
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/inflatable-cookie/effigy/releases/download/v0.18.3/effigy-x86_64-unknown-linux-gnu"
      sha256 "5d5d6df4359e8d75844026771570b9124bd21aedf7580afc01c52f766c0180c4"
    elsif Hardware::CPU.arm?
      url "https://github.com/inflatable-cookie/effigy/releases/download/v0.18.3/effigy-aarch64-unknown-linux-gnu"
      sha256 "81ff2a0fb9dc6c87250584b5a99122ad56058ee34fed45f93d1deeb43a513c0b"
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
