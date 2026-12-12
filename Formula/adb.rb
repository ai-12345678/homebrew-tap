class Adb < Formula
  desc "Android Debug Bridge command-line tool"
  homepage "https://developer.android.com/tools/adb"
  version "37.0.3"
  license :cannot_represent

  on_macos do
    url "https://dl.google.com/android/repository/platform-tools_r37.0.3-darwin.zip"
    sha256 "df21339b9371fef9b19264404338dc686f59a88a1dce634b963da344909001d6"

    depends_on macos: :big_sur
  end

  on_linux do
    url "https://dl.google.com/android/repository/platform-tools_r37.0.3-linux.zip"
    sha256 "214548146cadb2ca3508143d8a1d4be4c59de5bb837253e3ede89ed74cf450d1"

    depends_on arch: :x86_64
  end

  def install
    bin.install "adb"
    prefix.install "NOTICE.txt"
  end

  test do
    assert_match "Version #{version}-", shell_output("#{bin}/adb version")
  end
end
