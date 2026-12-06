class Bcecmd < Formula
  desc "Command-line client for Baidu Object Storage"
  homepage "https://cloud.baidu.com/doc/BOS/s/qjwvyqegc"
  version "0.5.18"
  license :cannot_represent
  revision 1

  on_macos do
    on_arm do
      url "https://doc.bce.baidu.com/bos-optimization/arm64-mac-bcecmd-0.5.18.zip"
      sha256 "e110b4b018d3c38e514e89ec4d4747732a4e8f933344c23d921d164de5ae7556"
    end

    on_intel do
      url "https://doc.bce.baidu.com/bos-optimization/mac-bcecmd-0.5.18.zip"
      sha256 "f4e0e6eb73f7e7abff740671073711057e684fb6b62ed1f2b3ac17894a0f7f11"
    end
  end

  on_linux do
    on_arm do
      url "https://doc.bce.baidu.com/bos-optimization/arm64-linux-bcecmd-0.5.18.zip"
      sha256 "10222df4b2104e74319590b5010df122bb74b73dc1fb92b4e2f7dfb6d4d0bec7"
    end

    on_intel do
      url "https://doc.bce.baidu.com/bos-optimization/linux-bcecmd-0.5.18.zip"
      sha256 "c505eff99cc6ad52db8c58d36c72f6d7eef7dda8a8666cb1d33183e7509c412b"
    end
  end

  def install
    bin.install "bcecmd"
    bin.install_symlink bin/"bcecmd" => "bce"
  end

  test do
    assert_match "bcecmd v#{version}", shell_output("#{bin}/bce --version")
    assert_match "bos ls", shell_output("#{bin}/bce --conf-path #{testpath} bos ls --help")
  end
end
