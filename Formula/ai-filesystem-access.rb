# Written by update.sh; edit that file instead.
class AiFilesystemAccess < Formula
  desc "Policy-controlled local file access for AI assistants over MCP"
  homepage "https://github.com/mborchuk/ai-filesystem-access"
  version "0.5.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/mborchuk/ai-filesystem-access/releases/download/v0.5.0/ai-filesystem-access_0.5.0_darwin_arm64.tar.gz"
      sha256 "ebf0fb41b792936266780f10e7307fb48dd536124e144c3957311485717f229b"
    end
    on_intel do
      url "https://github.com/mborchuk/ai-filesystem-access/releases/download/v0.5.0/ai-filesystem-access_0.5.0_darwin_amd64.tar.gz"
      sha256 "3acbb99398a4233718ecf35a05e655193d36798e09119e63a2f2b92b843c7c00"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/mborchuk/ai-filesystem-access/releases/download/v0.5.0/ai-filesystem-access_0.5.0_linux_arm64.tar.gz"
      sha256 "8ac320b7a261a368034f28e328d2e131dc0c1a7ca63b485a81a1d47e351f0ce7"
    end
    on_intel do
      url "https://github.com/mborchuk/ai-filesystem-access/releases/download/v0.5.0/ai-filesystem-access_0.5.0_linux_amd64.tar.gz"
      sha256 "ca1cd3338d08580db5ca75ae9cc1f5532636c90c63483b8390cd61edaa7ec334"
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
