class AgentKakao < Formula
  include Language::Python::Virtualenv

  desc "KakaoTalk as a CLI and MCP server for AI agents, with allowlisted rooms"
  homepage "https://github.com/seunggabi/agent-kakao"
  url "https://github.com/seunggabi/agent-kakao/archive/refs/tags/v1.11.0.tar.gz"
  sha256 "a8c4781e28d136f7e15aa9d814d4a9a77fa2f18368070cc2462dd36778272f5c"
  license "MIT"

  depends_on :macos
  depends_on "python@3.15"

  def install
    virtualenv_install_with_resources
  end

  def caveats
    <<~EOS
      agent-kakao drives KakaoTalk for Mac through Accessibility.
      Allow the app that runs it (Terminal, iTerm, or your MCP client such as
      Claude Code or Claude Desktop) in System Settings >
      Privacy & Security > Accessibility, then restart that app.

      Then set up your own chat and the sending switch, and check:
        agent-kakao init
        agent-kakao doctor
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/agent-kakao --version")
  end
end
