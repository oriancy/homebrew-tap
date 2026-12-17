class Stackguard < Formula
  desc "Local zero-telemetry security linter for MCP, n8n, Docker & Caddy/Traefik (native Rust binary)"
  homepage "https://stackguard.oriancy.com"
  version "0.4.2"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/oriancy/stackguard/releases/download/v0.4.2/stackguard-v0.4.2-aarch64-apple-darwin.tar.gz"
      sha256 "70fbecb09d20c8197092052a1d012b96434c30d57553eb528b165fcc8a965e44"
    end
    on_intel do
      url "https://github.com/oriancy/stackguard/releases/download/v0.4.2/stackguard-v0.4.2-x86_64-apple-darwin.tar.gz"
      sha256 "59d8e18db1dfe7eec76d7c5134a3a2a34b62bbb51cc05fab311420eea454bed9"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/oriancy/stackguard/releases/download/v0.4.2/stackguard-v0.4.2-aarch64-unknown-linux-musl.tar.gz"
      sha256 "210022adbc231d2c5da134f88e63078505895674b3351ea15fccd2616917efdd"
    end
    on_intel do
      url "https://github.com/oriancy/stackguard/releases/download/v0.4.2/stackguard-v0.4.2-x86_64-unknown-linux-musl.tar.gz"
      sha256 "9bde6931982bdd9e0f812ea5f908b86c1f47c9b1eae4af5d6688a7490d089ae7"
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
