class Lnr < Formula
  desc "Modern, high-performance CLI & TUI light novel reader and downloader"
  homepage "https://github.com/SakagamiJun/lightnovel-tui"
  version "0.2.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/SakagamiJun/lightnovel-tui/releases/download/v#{version}/lnr-v#{version}-darwin-arm64.tar.gz"
      sha256 "b70ef9b05d0b5948b8c74f49839fa0c42c10a11af913da105855edfe995fe874"
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/SakagamiJun/lightnovel-tui/releases/download/v#{version}/lnr-v#{version}-linux-amd64.tar.gz"
      sha256 "f67fdf1a5ec4524b56e3a9be38532399ceb33b1f4ff86c3f235eefb189dacd81"
    end
  end

  def install
    bin.install "lnr"
    bin.install "lnr-tui"
    bin.install_symlink "lnr-tui" => "lightnovel-tui"

    generate_completions_from_executable(bin/"lnr", "completion")
  end

  test do
    assert_match "LightNovelReader CLI", shell_output("#{bin}/lnr --help")
    assert_match "LightNovelReader CLI", shell_output("#{bin}/lnr version")
  end
end
