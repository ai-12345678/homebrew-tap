class Gost < Formula
  desc "Forward proxy and tunneling tool"
  homepage "https://gost.run/"
  version "3.3.3"
  license "MIT"

  depends_on macos: :ventura

  on_macos do
    on_arm do
      url "https://github.com/go-gost/gost/releases/download/v3.3.3/gost_3.3.3_darwin_arm64.tar.gz"
      sha256 "12ea2773f2cb455af0f157e6456667637014101cca0f79c38e42b3b35f8c1b6b"
    end

    on_intel do
      url "https://github.com/go-gost/gost/releases/download/v3.3.3/gost_3.3.3_darwin_amd64.tar.gz"
      sha256 "bf3b9b8ae647ea74aff928e646f3486239e79634d3a5a4ed7f742c055ac1c7bb"
    end
  end

  def install
    bin.install "gost"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/gost -V")
  end
end
