# homebrew-tap

Homebrew formulas in this tap. FFmpeg and Go 1.26.7/1.27.0 require macOS on Apple Silicon; Go 1.27.1 targets Linux ARM64; Postman CLI supports macOS on Apple Silicon and Intel. GOST supports both architectures on macOS Ventura or later. The versioned FFmpeg and Go formulas are keg-only, so use their installation paths to check the installed versions.

## FFmpeg 5.0

```bash
brew trust --formula ai-12345678/tap/ffmpeg@5.0
brew install ai-12345678/tap/ffmpeg@5.0
"$(brew --prefix ai-12345678/tap/ffmpeg@5.0)/bin/ffmpeg" -version
```

## Go 1.26.7

```bash
brew trust --formula ai-12345678/tap/go@1.26.7
brew install ai-12345678/tap/go@1.26.7
"$(brew --prefix ai-12345678/tap/go@1.26.7)/bin/go" version
```

## Go 1.27.0

```bash
brew trust --formula ai-12345678/tap/go@1.27.0
brew install ai-12345678/tap/go@1.27.0
"$(brew --prefix ai-12345678/tap/go@1.27.0)/bin/go" version
```

## Go 1.27.1 (Linux ARM64)

```bash
brew update
brew trust --formula ai-12345678/tap/go@1.27.1
brew install ai-12345678/tap/go@1.27.1
"$(brew --prefix ai-12345678/tap/go@1.27.1)/bin/go" version
brew link --overwrite --force ai-12345678/tap/go@1.27.1
```

## GOST 3.3.3

```bash
brew install ai-12345678/tap/gost
"$(brew --prefix ai-12345678/tap/gost)/bin/gost" -V
```

Homebrew automatically selects the binary for your Mac. Both archives are also available directly from the GOST release.

| Mac | Architecture | Download |
| --- | --- | --- |
| Intel | `x86_64` | [gost_3.3.3_darwin_amd64.tar.gz](https://github.com/go-gost/gost/releases/download/v3.3.3/gost_3.3.3_darwin_amd64.tar.gz) |
| Apple Silicon | `arm64` | [gost_3.3.3_darwin_arm64.tar.gz](https://github.com/go-gost/gost/releases/download/v3.3.3/gost_3.3.3_darwin_arm64.tar.gz) |

## Postman CLI 1.59.0

```bash
brew trust --formula ai-12345678/tap/postman-cli
brew install ai-12345678/tap/postman-cli
postman --version
```

## Python 3 (standalone via uv)

Download the [standalone uv archive](https://github.com/astral-sh/uv/releases/latest) for your OS and CPU architecture. On macOS, choose `aarch64-apple-darwin` for Apple Silicon or `x86_64-apple-darwin` for Intel. Extract the archive and open a terminal in the directory containing the `uv` executable.

On macOS or Linux, run:

```bash
export UV_PYTHON_INSTALL_DIR="$HOME/.local/share/uv/python"
./uv --no-config python install --no-bin 3
python3_path="$(./uv --no-config python find --managed-python --no-project 3)"
"$python3_path" --version
```

uv downloads a prebuilt CPython 3 for your platform into `UV_PYTHON_INSTALL_DIR`. Run Python using the path returned by `uv python find`. With `--no-bin`, uv leaves your existing `python3` command in place and skips creating a launcher in your bin directory.

## Baidu BOS CMD 0.5.18

```bash
brew trust --formula ai-12345678/tap/bcecmd
brew install ai-12345678/tap/bcecmd
bce --version
```

If you already installed `bcecmd` from this tap, run `brew update` and `brew upgrade ai-12345678/tap/bcecmd` to get the `bce` command. Homebrew links `bce` to `bcecmd`, so both names use the same BOS configuration.

Configure your access key, secret key, and bucket region interactively with `bce -c`, then use these commands with your own bucket and object names.

```bash
bce bos ls
bce bos ls bos:/my-bucket/
bce bos cp bos:/my-bucket/example.txt ./example.txt
```

For a standalone download, extract the ZIP and run the official binary as `./bcecmd`. See the [Baidu BOS CMD documentation](https://cloud.baidu.com/doc/BOS/s/hjwvyqds3) for more commands.

| Platform | Standalone download |
| --- | --- |
| macOS Intel | [mac-bcecmd-0.5.18.zip](https://doc.bce.baidu.com/bos-optimization/mac-bcecmd-0.5.18.zip) |
| macOS Apple Silicon | [arm64-mac-bcecmd-0.5.18.zip](https://doc.bce.baidu.com/bos-optimization/arm64-mac-bcecmd-0.5.18.zip) |
| Linux x86-64 | [linux-bcecmd-0.5.18.zip](https://doc.bce.baidu.com/bos-optimization/linux-bcecmd-0.5.18.zip) |
| Linux ARM64 | [arm64-linux-bcecmd-0.5.18.zip](https://doc.bce.baidu.com/bos-optimization/arm64-linux-bcecmd-0.5.18.zip) |

## Android Debug Bridge (adb) 37.0.3

Install just `adb` from Google's [Android SDK Platform-Tools](https://developer.android.com/tools/releases/platform-tools) on macOS 11 or later (Apple Silicon or Intel) or Linux x86-64. Android Studio is optional.

```bash
brew update
brew tap ai-12345678/tap
brew trust --formula ai-12345678/tap/adb
brew install ai-12345678/tap/adb
adb version
```

If you already have `adb` from the `android-platform-tools` cask, you can keep using that copy. Both packages link the same command. To list connected devices and emulators, run `adb devices -l`.

## Skopeo 1.25.2

```bash
brew trust --formula ai-12345678/tap/skopeo
brew install ai-12345678/tap/skopeo
skopeo --version
```

This formula builds from upstream source using the Homebrew core build configuration. No custom bottles are published. Skopeo can inspect and copy registry images without a Docker daemon.

```bash
skopeo inspect docker://docker.io/library/ubuntu:22.04
skopeo copy docker://docker.io/library/ubuntu:22.04 oci:./ubuntu-oci:22.04
```

## Sandbox

Sandbox 2026.12.20 for Apple Silicon Macs packages the ad-hoc signed CLI from build `4510663` with its embedded Linux ARM64 port agent. Homebrew installs the official Microsandbox runtime as a dependency.

```bash
brew tap superradcompany/tap
brew tap ai-12345678/tap
brew trust --formula superradcompany/tap/microsandbox
brew trust --formula ai-12345678/tap/sandbox
brew install ai-12345678/tap/sandbox
sandbox --help
brew test ai-12345678/tap/sandbox
```

To upgrade an existing installation, run `brew update && brew upgrade ai-12345678/tap/sandbox`. Restart connected agent clients to load the updated MCP server. Verify the installed version with `brew list --versions sandbox`.

Run `sandbox ./demo` as your normal user to start a workspace with Ubuntu 22.04. To choose a different OCI image for a new workspace, run `sandbox ./demo-24 -r ubuntu:24.04`. Microsandbox pulls the image if needed. Each project reuses its disk, so use a new directory to switch images.

Exit the terminal to leave the project running. Use `sandbox list` to see project paths and status. Run `sandbox stop ./demo` to end its tasks and release forwarded ports. Reopen it with `sandbox ./demo`. The `remove` command permanently deletes the system disk and retains the host workspace in `files/`.

Concurrent MCP connections to the same project now serialize file publication. If `edit_file` reports `file changed since read`, read the latest file and reapply the change. `write_file` replaces the complete file. External editors and shell commands do not participate in this lock.

[macOS usage and upgrade guide](https://ai-12345678.github.io/linux/mac-sandbox.html)

[Download the macOS ARM64 archive](https://raw.githubusercontent.com/ai-12345678/homebrew-tap/1d6206a4bdd569e554d022c77aedcb3da007a8ae/dist/sandbox/2026.12.20/sandbox-darwin-arm64.tar.gz) · [SHA256SUMS](https://raw.githubusercontent.com/ai-12345678/homebrew-tap/1d6206a4bdd569e554d022c77aedcb3da007a8ae/dist/sandbox/2026.12.20/SHA256SUMS)

For manual installation, install `superradcompany/tap/microsandbox` first, then run `shasum -a 256 -c SHA256SUMS` in the download directory before extracting the archive.
