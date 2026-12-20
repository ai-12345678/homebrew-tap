class Sandbox < Formula
  desc "Run project workspaces in Linux microVMs using Microsandbox"
  homepage "https://github.com/ai-12345678/homebrew-tap#sandbox"
  url "https://raw.githubusercontent.com/ai-12345678/homebrew-tap/1d6206a4bdd569e554d022c77aedcb3da007a8ae/dist/sandbox/2026.12.20/sandbox-darwin-arm64.tar.gz"
  version "2026.12.20"
  sha256 "139251dd781882c8da2e6ded2fb759bfb37848a4054b43b370be646ec6b4762c"

  depends_on arch: :arm64
  depends_on :macos
  depends_on "superradcompany/tap/microsandbox"

  def install
    bin.install "sandbox"
  end

  test do
    system "/usr/bin/codesign", "--verify", "--strict", bin/"sandbox"
    help = shell_output("#{bin}/sandbox --help")
    assert_match "sandbox list", help
    assert_match "sandbox remove PROJECT", help
    assert_match "sandbox stop PROJECT", help
    assert_match "sandbox mcp PROJECT", help
    assert_match "sandbox pull IMAGE", help
    assert_match "ROOTFS.tar", help
    assert_match "_sandbox_complete", shell_output("#{bin}/sandbox completion zsh")
  end
end
