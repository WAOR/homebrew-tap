class Tgeraser < Formula
  desc "无需管理员权限即可删除所有 Telegram 消息的命令行工具"
  homepage "https://github.com/WAOR/go-tgeraser"
  license "MIT"
  version "0.6.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/WAOR/go-tgeraser/releases/download/v0.6.0/tgeraser-darwin-arm64"
      sha256 "cc4c5bcad703a1bf0529eb61bfca61dca9b336b9a5eb4eb60432f7e153f5365c"
    else
      url "https://github.com/WAOR/go-tgeraser/releases/download/v0.6.0/tgeraser-darwin-amd64"
      sha256 "b6a50cff8797c808a2eddc992562a37c205edca8bfaed68461eb3af36f472aed"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/WAOR/go-tgeraser/releases/download/v0.6.0/tgeraser-linux-arm64"
      sha256 "c77f268a3ad3caffe2923eaf7dba3a72393b6305431c297d6efeb9d7c0840c6b"
    else
      url "https://github.com/WAOR/go-tgeraser/releases/download/v0.6.0/tgeraser-linux-amd64"
      sha256 "c787b8d3ed15f922767488d59fb3024aca8205a03f48add778094cd12979f017"
    end
  end

  def install
    binary = Dir["tgeraser*"].first
    bin.install binary => "tgeraser"
  end

  test do
    assert_match "tgeraser 版本", shell_output("#{bin}/tgeraser --version")
  end
end
