class Cstm < Formula
  desc "Local direct messaging between agent sessions"
  homepage "https://github.com/the-fabri/consortium"
  version "0.3.0"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/the-fabri/consortium/releases/download/v#{version}/cstm-aarch64-apple-darwin.tar.gz"
      sha256 "d1679e6d4dd0db5b5dbf1d7ea62a37b7eab558b30681392b30b0ae7e0d41f03b"
    end

    on_intel do
      url "https://github.com/the-fabri/consortium/releases/download/v#{version}/cstm-x86_64-apple-darwin.tar.gz"
      sha256 "c62eb54c2acfab6a76cf391d61250682afc45f5a7c935e3bc60492fcc6a683fd"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/the-fabri/consortium/releases/download/v#{version}/cstm-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "b70e5da51d531f4bdd709fabd67c6508a2a99ce6f1fce58526b776082eaaf695"
    end

    on_intel do
      url "https://github.com/the-fabri/consortium/releases/download/v#{version}/cstm-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "d19eddc8c03c58f24c580bd166473d9b88e687a23d42c443c00b667a8191a268"
    end
  end

  def install
    bin.install "cstm"
  end

  def caveats
    <<~EOS
      Run cstm setup codex, cstm setup agy, or cstm setup claude for each client you use.
      Check your installation with cstm doctor.
      Run cstm uninstall before removing the formula.
    EOS
  end

  test do
    assert_equal "cstm #{version}", shell_output("#{bin}/cstm --version").strip
  end
end
