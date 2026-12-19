class Stackguard < Formula
  desc "Local zero-telemetry security linter for MCP, n8n, Docker & Caddy/Traefik (native Rust binary)"
  homepage "https://stackguard.oriancy.com"
  version "0.4.3"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/oriancy/stackguard/releases/download/v0.4.3/stackguard-v0.4.3-aarch64-apple-darwin.tar.gz"
      sha256 "27551da363cf4831683a2c2166cc8854a8e822534f30d606db4c134ca087b8f8"
    end
    on_intel do
      url "https://github.com/oriancy/stackguard/releases/download/v0.4.3/stackguard-v0.4.3-x86_64-apple-darwin.tar.gz"
      sha256 "5df06b81595570f8be00400f1545c754ee1950109b6356372421f1cd3697e65c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/oriancy/stackguard/releases/download/v0.4.3/stackguard-v0.4.3-aarch64-unknown-linux-musl.tar.gz"
      sha256 "d976b6306f3a5f4d9be2c88bf0d050c1877641968794e48bce077395bf010e89"
    end
    on_intel do
      url "https://github.com/oriancy/stackguard/releases/download/v0.4.3/stackguard-v0.4.3-x86_64-unknown-linux-musl.tar.gz"
      sha256 "150507b7c5ae74b622b4c54819f53c1d7e6ea4e67524dbdc3cffe333d2a5f09e"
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
