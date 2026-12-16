class Stackguard < Formula
  desc "Local zero-telemetry security linter for MCP, n8n, Docker & Caddy/Traefik (native Rust binary)"
  homepage "https://stackguard.oriancy.com"
  version "0.4.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/oriancy/stackguard/releases/download/v0.4.0/stackguard-v0.4.0-aarch64-apple-darwin.tar.gz"
      sha256 "218235f46588e32b7056d0fd4c61e9a3b8dc7f1b8927cf34c37ac8c20aae6097"
    end
    on_intel do
      url "https://github.com/oriancy/stackguard/releases/download/v0.4.0/stackguard-v0.4.0-x86_64-apple-darwin.tar.gz"
      sha256 "cd24f493ac905ee2c587cd406aeca8f4921c00460f829b0d3c5e86ebe0181ebd"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/oriancy/stackguard/releases/download/v0.4.0/stackguard-v0.4.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "552d3bc2983b8c117944173c7900af71541c9aeeb3d6716bf542d339d35acafd"
    end
    on_intel do
      url "https://github.com/oriancy/stackguard/releases/download/v0.4.0/stackguard-v0.4.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "7b6c2bf803bf0a4ca9c6f140434655d3ff60ca26f127210304c4ec3162dd1fcd"
    end
  end

  def install
    bin.install "stackguard"
    bin.install_symlink bin/"stackguard" => "stackguard-cli"
  end

  test do
    assert_match "StackGuard CLI v", shell_output("#{bin}/stackguard --help")
    assert_match(/\A\d+\.\d+\.\d+\z/, shell_output("#{bin}/stackguard --version").strip)
  end
end
