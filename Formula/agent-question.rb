class AgentQuestion < Formula
  desc "Asynchronous human-in-the-loop question queue, TUI, and agent extension"
  homepage "https://github.com/DerekStride/agent-question"
  version "0.1.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/DerekStride/agent-question/releases/download/v#{version}/agent-question-v#{version}-aarch64-apple-darwin.tar.gz"
      sha256 "09f451f4aebcfec92108fe4b59d075ebd8910f2c07683003aa753f0697ac84ea"
    end

    on_intel do
      url "https://github.com/DerekStride/agent-question/releases/download/v#{version}/agent-question-v#{version}-x86_64-apple-darwin.tar.gz"
      sha256 "bce149ef834ab6e43255dd7824ed327eaeff3fca5f0b089502b85bcf3af7ef25"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/DerekStride/agent-question/releases/download/v#{version}/agent-question-v#{version}-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "70fa984be5e81daafecdc95cd1a05e349a6ca47850083143dc311263cb81927d"
    end

    on_intel do
      url "https://github.com/DerekStride/agent-question/releases/download/v#{version}/agent-question-v#{version}-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "d3bb6af2eb76b20ef2673756f23bd083d7caf77d8aaa1fa75cb9781ecea9c912"
    end
  end

  def install
    bin.install "agent-question"
  end

  test do
    ENV["AGENT_QUESTION_DIR"] = (testpath/"state").to_s
    id = shell_output("#{bin}/agent-question ask --question 'Proceed?' --option yes --option no").strip
    assert_match(/\A[0-9A-HJKMNP-TV-Z]{26}\z/, id)
    answered = shell_output("#{bin}/agent-question answer #{id} --select yes --json")
    assert_match '"status":"answered"', answered
  end
end
