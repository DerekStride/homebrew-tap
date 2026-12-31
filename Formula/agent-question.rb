class AgentQuestion < Formula
  desc "Asynchronous human-in-the-loop question queue, TUI, and agent extension"
  homepage "https://github.com/DerekStride/agent-question"
  version "0.2.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/DerekStride/agent-question/releases/download/v#{version}/agent-question-v#{version}-aarch64-apple-darwin.tar.gz"
      sha256 "505d1cf271f53ace461be5d91b1883c28afe4d1b3837907fa4abcb6afecc5e44"
    end

    on_intel do
      url "https://github.com/DerekStride/agent-question/releases/download/v#{version}/agent-question-v#{version}-x86_64-apple-darwin.tar.gz"
      sha256 "6e9326ade5c0aba2477e61fc3fc5421f6ce024a5a0fa2b10e027731e4dc61cc9"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/DerekStride/agent-question/releases/download/v#{version}/agent-question-v#{version}-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "05a4405f3f7548b7032ebeb50582c9fe55caeff2a235ccdc30d32f5dbe79182d"
    end

    on_intel do
      url "https://github.com/DerekStride/agent-question/releases/download/v#{version}/agent-question-v#{version}-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "f2ef13a604f28d5e1f2b740f882e52022f2e28d127d89b08a9ef70977f9c7c0f"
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
