# Written by update.sh; edit that file instead.
class AiFilesystemAccess < Formula
  desc "Policy-controlled local file access for AI assistants over MCP"
  homepage "https://github.com/mborchuk/ai-filesystem-access"
  version "0.6.2"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/mborchuk/ai-filesystem-access/releases/download/v0.6.2/ai-filesystem-access_0.6.2_darwin_arm64.tar.gz"
      sha256 "04d88323e59cfadfa17bd46a4bead3601dca75fba530bfa5ee06ae4cc74dfc76"
    end
    on_intel do
      url "https://github.com/mborchuk/ai-filesystem-access/releases/download/v0.6.2/ai-filesystem-access_0.6.2_darwin_amd64.tar.gz"
      sha256 "ef1bc3bc4f2569083daec53bd32cda4c0696930650876148d16ec79c1a49de45"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/mborchuk/ai-filesystem-access/releases/download/v0.6.2/ai-filesystem-access_0.6.2_linux_arm64.tar.gz"
      sha256 "ff0ae4cc1adcdb068946c8caab57b1e7b9a06f8ecbe9d005e0fc484c987d9269"
    end
    on_intel do
      url "https://github.com/mborchuk/ai-filesystem-access/releases/download/v0.6.2/ai-filesystem-access_0.6.2_linux_amd64.tar.gz"
      sha256 "7fe6c0b3c2951e08f76b43ed0862f7250e1b33e7a07676664b8c35e8d58be037"
    end
  end

  def install
    bin.install "ai-filesystem-access"
  end

  def caveats
    <<~EOS
      To give Claude Desktop access to a folder:
        ai-filesystem-access init
        ai-filesystem-access clients add claude-desktop
        ai-filesystem-access permissions grant --client claude-desktop --path ~/Work --access read_only
        ai-filesystem-access setup claude-desktop --apply
      Restart your AI clients after every upgrade.
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/ai-filesystem-access version")
    ENV["AI_FILESYSTEM_ACCESS_CONFIG"] = testpath/"config.yaml"
    system bin/"ai-filesystem-access", "init"
    system bin/"ai-filesystem-access", "config", "validate"
  end
end
