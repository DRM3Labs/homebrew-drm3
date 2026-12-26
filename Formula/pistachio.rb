class Pistachio < Formula
  desc "Pistachio P2P AI inference gateway and CLI for Morpheus"
  homepage "https://github.com/DRM3Labs-OSS/pistachio-morpheus-ai-p2p-client"
  version "1.1.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/DRM3Labs-OSS/pistachio-morpheus-ai-p2p-client/releases/download/v#{version}/pistachio-v#{version}-aarch64-apple-darwin.tar.gz",
          verified: "github.com/DRM3Labs-OSS/pistachio-morpheus-ai-p2p-client/"
      sha256 "eb6c3b9bbd603351bf534738dd0fc6382a3b916e8506db9daa5c882279c9ab24"
    end
    on_intel do
      url "https://github.com/DRM3Labs-OSS/pistachio-morpheus-ai-p2p-client/releases/download/v#{version}/pistachio-v#{version}-x86_64-apple-darwin.tar.gz",
          verified: "github.com/DRM3Labs-OSS/pistachio-morpheus-ai-p2p-client/"
      sha256 "0699be975bba6547e45a9dc8704372b1cb25cb85b1e793f2657e5178172bcbf8"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/DRM3Labs-OSS/pistachio-morpheus-ai-p2p-client/releases/download/v#{version}/pistachio-v#{version}-aarch64-unknown-linux-gnu.tar.gz",
          verified: "github.com/DRM3Labs-OSS/pistachio-morpheus-ai-p2p-client/"
      sha256 "8192a8ad1d33cbccfe6b31aa9abb63f3027d81f223e46d2a2a930a3a556036d8"
    end
    on_intel do
      url "https://github.com/DRM3Labs-OSS/pistachio-morpheus-ai-p2p-client/releases/download/v#{version}/pistachio-v#{version}-x86_64-unknown-linux-gnu.tar.gz",
          verified: "github.com/DRM3Labs-OSS/pistachio-morpheus-ai-p2p-client/"
      sha256 "fbfd16520a74d44d4c24111ddf32af0a565bb31f2fae6248a9be98f7429217f8"
    end
  end

  def install
    bin.install "pistachio"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/pistachio --version")
  end
end
