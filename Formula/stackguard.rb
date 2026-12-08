class Stackguard < Formula
  desc "Local zero-telemetry security linter for MCP, n8n, Docker & Caddy/Traefik"
  homepage "https://stackguard.oriancy.com"
  url "https://github.com/oriancy/stackguard/archive/refs/tags/v0.3.1.tar.gz"
  version "0.3.1"
  sha256 "3fa9f7df2bdb48438c89e8f24c47b3b305233deb38a892f6adceef8444b7caaf"
  license "MIT"
  head "https://github.com/oriancy/stackguard.git", branch: "main"

  depends_on "node"

  def install
    libexec.install "dist/cli.js"
    (bin/"stackguard").write <<~SH
      #!/bin/sh
      exec "#{Formula["node"].opt_bin}/node" "#{libexec}/cli.js" "$@"
    SH
    chmod 0755, bin/"stackguard"
    bin.install_symlink bin/"stackguard" => "stackguard-cli"
  end

  test do
    assert_match "StackGuard CLI v#{version}", shell_output("#{bin}/stackguard --help")
    assert_match version.to_s, shell_output("#{bin}/stackguard --version")
  end
end
