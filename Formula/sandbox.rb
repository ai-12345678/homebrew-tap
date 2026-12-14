class Sandbox < Formula
  desc "Run project workspaces in Linux microVMs using Microsandbox"
  homepage "https://github.com/ai-12345678/homebrew-tap#sandbox"
  url "https://raw.githubusercontent.com/ai-12345678/homebrew-tap/fd079a83a73f2088a9b1a6d28dddb6610b5e6ac3/dist/sandbox/2026.12.14/sandbox-darwin-arm64.tar.gz"
  version "2026.12.14"
  sha256 "dd631ef08b8d1f9fc43e2a1db871ab51aa8a9aa72e78c2df0c20578140390875"

  depends_on arch: :arm64
  depends_on :macos
  depends_on "superradcompany/tap/microsandbox"

  def install
    bin.install "sandbox"
  end

  test do
    system "/usr/bin/codesign", "--verify", "--strict", bin/"sandbox"
    help = shell_output("#{bin}/sandbox --help")
    assert_match "sandbox start PROJECT", help
    assert_match "sandbox stop PROJECT", help
    assert_match "_sandbox_complete", shell_output("#{bin}/sandbox completion zsh")
  end
end
