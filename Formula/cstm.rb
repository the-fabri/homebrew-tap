class Cstm < Formula
  desc "Local direct messaging between agent sessions"
  homepage "https://github.com/the-fabri/consortium"
  version "0.4.0"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/the-fabri/consortium/releases/download/v#{version}/cstm-aarch64-apple-darwin.tar.gz"
      sha256 "dab31f99604cc048dfbcfd1061af3c0c583903c6dfb8b1f4340a122a170c05d9"
    end

    on_intel do
      url "https://github.com/the-fabri/consortium/releases/download/v#{version}/cstm-x86_64-apple-darwin.tar.gz"
      sha256 "adf3916c685935b6fc22a4eec614b77a7160e4f710ce28d3f2763706eea0a1e8"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/the-fabri/consortium/releases/download/v#{version}/cstm-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "cd9a2068139017f72411e8d7263dcea6e9245079a731564c6f6a199dd8f42277"
    end

    on_intel do
      url "https://github.com/the-fabri/consortium/releases/download/v#{version}/cstm-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "ce176526cc37224e6397b01bb795585e37c713b22b10197291ad782255beead8"
    end
  end

  def install
    bin.install "cstm"
  end

  def caveats
    <<~EOS
      Run cstm setup codex, cstm setup agy, or cstm setup claude for each client you use.
      On Linux, use --service with setup to enable automatic worker updates.
      If cstm doctor reports an older service, repeat your setup command with --service.
      Restart manual workers yourself. Reopen client sessions to refresh MCP.
      Check your installation with cstm doctor.
      Run cstm uninstall before removing the formula.
    EOS
  end

  test do
    assert_equal "cstm #{version}", shell_output("#{bin}/cstm --version").strip
  end
end
