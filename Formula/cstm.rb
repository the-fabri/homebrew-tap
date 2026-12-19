class Cstm < Formula
  desc "Local direct messaging between agent sessions"
  homepage "https://github.com/the-fabri/consortium"
  version "0.1.0"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/the-fabri/consortium/releases/download/v#{version}/cstm-aarch64-apple-darwin.tar.gz"
      sha256 "3358ab200d478c3265a4a9ecd82464c7d7f1592eea5149af4c94cd78ee9a4882"
    end

    on_intel do
      url "https://github.com/the-fabri/consortium/releases/download/v#{version}/cstm-x86_64-apple-darwin.tar.gz"
      sha256 "9c3679875fcfc634d4b810fddd668040894def78ed8e276dad6fa01633480c0d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/the-fabri/consortium/releases/download/v#{version}/cstm-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "10ced392eb3ec9619929134105d92a33d1fbeb38d5ebd34fea834ad3a0215b39"
    end

    on_intel do
      url "https://github.com/the-fabri/consortium/releases/download/v#{version}/cstm-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "a003800208691704477b0b9b070baa9a1345a8b2c61fa75a58cc2bba1bc75e36"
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
