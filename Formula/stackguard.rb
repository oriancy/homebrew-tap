class Stackguard < Formula
  desc "Local zero-telemetry security linter for MCP, n8n, Docker & Caddy/Traefik (native Rust binary)"
  homepage "https://stackguard.oriancy.com"
  version "0.4.4"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/oriancy/stackguard/releases/download/v0.4.4/stackguard-v0.4.4-aarch64-apple-darwin.tar.gz"
      sha256 "c56df9012a9bebe483ba327272a88145327219e748d283e7af789c6ef2795304"
    end
    on_intel do
      url "https://github.com/oriancy/stackguard/releases/download/v0.4.4/stackguard-v0.4.4-x86_64-apple-darwin.tar.gz"
      sha256 "a3e12887328a24fadd91e7023ea9b7acc444296eaf8a885fe5aeab2b2dcbd50c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/oriancy/stackguard/releases/download/v0.4.4/stackguard-v0.4.4-aarch64-unknown-linux-musl.tar.gz"
      sha256 "c8a69da5a02928cfdb1b37766e787f8d932aa42757056124b81142784e697e9e"
    end
    on_intel do
      url "https://github.com/oriancy/stackguard/releases/download/v0.4.4/stackguard-v0.4.4-x86_64-unknown-linux-musl.tar.gz"
      sha256 "0f0e3a615dcd5b01da8ef0ae80e2b1d6acf2544192094958f0dc91fcfc9165f2"
    end
  end

  def install
    bin.install "stackguard"
    bin.install_symlink bin/"stackguard" => "stackguard-cli"
  end

  test do
    assert_match "StackGuard CLI v#{version}", shell_output("#{bin}/stackguard --help")
    assert_match version.to_s, shell_output("#{bin}/stackguard --version")
  end
end
