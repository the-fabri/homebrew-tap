class Cstm < Formula
  desc "Local direct messaging between agent sessions"
  homepage "https://github.com/the-fabri/consortium"
  version "0.5.0"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/the-fabri/consortium/releases/download/v#{version}/cstm-aarch64-apple-darwin.tar.gz"
      sha256 "cd12f766ea8f5e5621f9a41638fa3a7f1ec36c0c1c0d39c4827b593b8b2d247d"
    end

    on_intel do
      url "https://github.com/the-fabri/consortium/releases/download/v#{version}/cstm-x86_64-apple-darwin.tar.gz"
      sha256 "c5f692431f14cec69ae2979a2e240ac575b18f82fa5f8f2d11a3367fb51e3341"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/the-fabri/consortium/releases/download/v#{version}/cstm-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "363d853fc1e66bae432ce7d97302e89ee195ae85ca22e9bfe14660e584990c75"
    end

    on_intel do
      url "https://github.com/the-fabri/consortium/releases/download/v#{version}/cstm-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "e38d78f3f9e2fd652841c51d9e41a2c7cbaa60a279eb5067d4fa5347fd6f24d7"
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
