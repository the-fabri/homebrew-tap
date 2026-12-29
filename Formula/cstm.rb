class Cstm < Formula
  desc "Local direct messaging between agent sessions"
  homepage "https://github.com/the-fabri/consortium"
  version "0.6.0"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/the-fabri/consortium/releases/download/v#{version}/cstm-aarch64-apple-darwin.tar.gz"
      sha256 "cb5cb7337a63512d41d551bad2eec7e42ea096514d72a1d8a86a4953f8030dfe"
    end

    on_intel do
      url "https://github.com/the-fabri/consortium/releases/download/v#{version}/cstm-x86_64-apple-darwin.tar.gz"
      sha256 "ea77be2f51760cb35abee7748b8627a9e5729679a08391840bf4a488a64924c2"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/the-fabri/consortium/releases/download/v#{version}/cstm-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "fb1e26fcc5d88df15bc0dd3bb87556d6a039932c350c1a588f2fc7203a7d3072"
    end

    on_intel do
      url "https://github.com/the-fabri/consortium/releases/download/v#{version}/cstm-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "450ab4c3c73ee6b99255be7eae327ba339f8ba6181928e07a6c6f83e20061948"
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
