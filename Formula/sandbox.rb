class Sandbox < Formula
  desc "Run project workspaces in Linux microVMs using Microsandbox"
  homepage "https://github.com/ai-12345678/homebrew-tap#sandbox"
  url "https://raw.githubusercontent.com/ai-12345678/homebrew-tap/d671df84cc24de54732f1f2bc6d74ae52b807cb1/dist/sandbox/2026.12.17/sandbox-darwin-arm64.tar.gz"
  version "2026.12.17"
  sha256 "3da24ba1f5407dc08e0c9cedc6af9f66e34a6f19cb82bb858702ddc43d116e03"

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
    assert_match "OCI image reference", shell_output("#{bin}/sandbox demo -r ./rootfs.tar 2>&1", 2)
    assert_match "_sandbox_complete", shell_output("#{bin}/sandbox completion zsh")
  end
end
