class Sandbox < Formula
  desc "Run project workspaces in Linux microVMs using Microsandbox"
  homepage "https://github.com/ai-12345678/homebrew-tap#sandbox"
  url "https://raw.githubusercontent.com/ai-12345678/homebrew-tap/be7c4fa85ed04cd4de6c852f141e652700c828e1/dist/sandbox/2026.12.11/sandbox-darwin-arm64.tar.gz"
  version "2026.12.11"
  sha256 "f3884d8ea4e14490f7cced17fe95883e1714f0d9cd017bff85fe82cf812c840c"

  depends_on arch: :arm64
  depends_on :macos
  depends_on "superradcompany/tap/microsandbox"

  def install
    bin.install "sandbox"
  end

  test do
    system "/usr/bin/codesign", "--verify", "--strict", bin/"sandbox"
    system bin/"sandbox", "--help"
    assert_match "_sandbox_complete", shell_output("#{bin}/sandbox completion zsh")
  end
end
